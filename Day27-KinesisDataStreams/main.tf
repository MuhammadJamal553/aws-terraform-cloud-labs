terraform{
    required_providers{
        aws = {
            source = "hashicorp/aws"
            version= "~> 5.0"
        }
    }
}

provider "aws" {
    region                      = "us-east-1"
    access_key                  = "test"
    secret_key                  = "test"
    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_requesting_account_id  = true

    endpoints {
        kinesis = "http://127.0.0.1:4566"
        iam     = "http://127.0.0.1:4566"
        lambda  = "http://127.0.0.1:4566"
        logs    = "http://127.0.0.1:4566"
    }
}



data "archive_file" "lambda_zip" {
    type        = "zip"
    source_file = "lambda_function.py"
    output_path = "lambda_function.zip"
}

# 1. Amazon Kinesis Data Stream (1 Shard = up to 1 MB/sec ingest, 2 MB/sec read)
resource "aws_kinesis_stream" "telemetry_stream" {
    name                = "day27_telemetry_stream"
    shard_count         = 1
    retention_period    = 24 # Hours
}

# 1. Amazon Kinesis Data Stream (1 Shard = up to 1 MB/sec ingest, 2 MB/sec read)
resource "aws_iam_role" "lambda_kinesis_role" {
    name                = "da27_lambda_kinesis_role"
    assume_role_policy  = jsonencode ({
        Version     = "2012-10-17"
        Statement   = [{
            Action      = "sts:AssumeRole"
            Effect      = "Allow"
            Principal   = {Service = "lambda.amazonaws.com"}
        }]
    })
}

# 3. Least-Privilege Policy to Read Kinesis Shards & Write Logs
resource "aws_iam_role_policy" "kinesis_read_policy" {
    name    = "day27_kinesis_read_policy"
    role    = aws_iam_role.lambda_kinesis_role.id
    policy  = jsonencode ({
        Version     = "2012-10-17"
        Statement   = [{
            Effect  = "Allow"
            Action  = [
                "kinesis:GetRecords",
                "kinesis:GetShardIterator",
                "kinesis:DescribeStream",
                "kinesis:DescribeStreamSummary",
                "kinesis:ListShards",
                "kinesis:ListStreams",
            ]
            Resource = aws_kinesis_stream.telemetry_stream.arn
        },
        {
            Effect  = "Allow"
            Action  = [
                "logs:CreateLogGroup",
                "logs:CreateLogStream",
                "logs:PutLogEvents",
            ]
            Resource = "arn:aws:logs:*:*:*"
        }]
    })
}


# 4. Lambda Stream Consumer Function
resource "aws_lambda_function" "stream_consumer" {
    filename        = data.archive_file.lambda_zip.output_path
    function_name   = "day27-kinesis-stream-consumer"
    role            = aws_iam_role.lambda_kinesis_role.arn
    handler         = "lambda_function.lambda_handler"
    source_code_hash= data.archive_file.lambda_zip.output_base64sha256
    runtime         = "python3.12"
}

# 5. Event Source Mapping (Kinesis Stream -> Lambda)
resource "aws_lambda_event_source_mapping" "kinesis_trigger" {
    event_source_arn    = aws_kinesis_stream.telemetry_stream.arn
    function_name       = aws_lambda_function.stream_consumer.arn
    starting_position   = "LATEST"
    batch_size          = 5
}

output "Kinesis_stream_arn" {
    value   = aws_kinesis_stream.telemetry_stream.arn
} 
