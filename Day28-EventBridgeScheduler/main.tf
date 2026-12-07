terraform{
    required_providers{
        aws = {
            source = "hashicorp/aws"
            version = "~> 5.0"
        }
    }
}

provider "aws" {
    region                      = "us-east-1"
    access_key                  = "test"
    secret_key                  = "test"
    skip_credentials_validation  = true
    skip_metadata_api_check    = true
    skip_requesting_account_id  = true

    endpoints{
        cloudwatchevents  = "http://127.0.0.1:4566"
        dynamodb            = "http://127.0.0.1:4566"
        iam                 = "http://127.0.0.1:4566"
        lambda              = "http://127.0.0.1:4566"
        logs                = "http://127.0.0.1:4566"
    }
}



data "archive_file" "lambda_zip"{
    type        = "zip"
    source_file = "lambda_function.py"
    output_path = "lambda_function.zip"
}

# 1. DynamoDB Audit Table to Record Scheduled Executions
resource "aws_dynamodb_table" "audit_table" {
    name        = "day28-scheduled-audit-log"
    billing_mode= "PAY_PER_REQUEST"
    hash_key    = "RunId"

    attribute {
        name    = "RunId"
        type    = "S"
    }
}

# 2. IAM Execution Role & Least-Privilege Policy for Lambda
resource "aws_iam_role" "scheduler_lambda_role"{
    name    = "day28_scheduled_lambda_role"
    assume_role_policy = jsonencode ({
        Version     = "2012-10-17"
        Statement    = [{
            Action      = "sts:AssumeRole"
            Effect      = "Allow"
            Principal   = {Service = "lambda.amazonaws.com"}
        }]
    })
}
resource "aws_iam_role_policy" "lambda_audit_write"{
    name    = "day28_lambda_dynamo_write"
    role    = aws_iam_role.scheduler_lambda_role.id
    policy = jsonencode ({
        Version     = "2012-10-17"
        Statement    = [{
            Action      = "dynamodb:PutItem"
            Effect      = "Allow"
            Resource    = aws_dynamodb_table.audit_table.arn
        },
        {
            Effect      = "Allow"
            Action      = ["logs:CreateLogGroup","logs:CreateLogStream", "logs:PutLogEvents"]
            Resource    = "arn:aws:logs:*:*:*"
        }
        ]
    })
}

# 3. Lambda Worker Function
resource "aws_lambda_function" "cleanup_worker" {
    filename        = data.archive_file.lambda_zip.output_path
    function_name    = "day28-scheduled-cleanup-worker"
    role            = aws_iam_role.scheduler_lambda_role.arn
    handler         = "lambda_function.lambda_handler"
    source_code_hash= data.archive_file.lambda_zip.output_base64sha256
    runtime         = "python3.12"

    environment {
        variables = {
            AUDIT_TABLE = aws_dynamodb_table.audit_table.name
        }
    }
}

# 4. EventBridge Scheduled Rule (Runs automatically every 1 minute)
resource "aws_cloudwatch_event_rule" "every_minute_schedule" {
    name                = "day28-every-minute-cleanup"
    description         = "Triggers cleanup lambda automatically every 1 minute"
    schedule_expression = "rate(1 minute)"
}

resource "aws_cloudwatch_event_target" "lambda_schedule_target" {
    rule        = aws_cloudwatch_event_rule.every_minute_schedule.name
    target_id   = "TriggerCleanupLambda"
    arn         = aws_lambda_function.cleanup_worker.arn
}

resource "aws_lambda_permission" "allow_eventbridge_schedule" {
    statement_id= "AllowExecutionFromEventBridgeSchedule"
    action      = "lambda:InvokeFunction"
    function_name= aws_lambda_function.cleanup_worker.function_name
    principal   = "events.amazonaws.com"
    source_arn  = aws_cloudwatch_event_rule.every_minute_schedule.arn
}

output "schedule_rule_arn" {
    value   = aws_cloudwatch_event_rule.every_minute_schedule.arn
}