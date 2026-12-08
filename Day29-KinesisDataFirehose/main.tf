terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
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

  s3_use_path_style = true

  endpoints {
    firehose = "http://127.0.0.1:4566"
    iam      = "http://127.0.0.1:4566"
    s3       = "http://127.0.0.1:4566"
  }
}

# 1. Destination S3 Data Lake Bucket
resource "aws_s3_bucket" "data_lake_bucket" {
  bucket        = "day29-streaming-data-lake-bucket"
  force_destroy = true
}

# 2. IAM Role Allowing Firehose to Write Objects to S3
resource "aws_iam_role" "firehose_role" {
  name = "day29_firehose_s3_role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "firehose.amazonaws.com" }
    }]
  })
}

resource "aws_iam_role_policy" "firehose_s3_policy" {
  name = "day29_firehose_s3_write"
  role = aws_iam_role.firehose_role.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = [
        "s3:AbortMultipartUpload",
        "s3:GetBucketLocation",
        "s3:GetObject",
        "s3:ListBucket",
        "s3:ListBucketMultipartUploads",
        "s3:PutObject"
      ]
      Resource = [
        aws_s3_bucket.data_lake_bucket.arn,
        "${aws_s3_bucket.data_lake_bucket.arn}/*"
      ]
    }]
  })
}

# 3. Kinesis Data Firehose Delivery Stream -> S3
resource "aws_kinesis_firehose_delivery_stream" "s3_delivery_stream" {
  name        = "day29-clickstream-firehose"
  destination = "extended_s3"

  extended_s3_configuration {
    role_arn            = aws_iam_role.firehose_role.arn
    bucket_arn          = aws_s3_bucket.data_lake_bucket.arn
    prefix              = "clickstream/year=!{timestamp:yyyy}/month=!{timestamp:MM}/day=!{timestamp:dd}/"
    error_output_prefix = "errors/!{firehose:error-output-type}/"
    buffering_size      = 1  # Flush to S3 at 1 MB
    buffering_interval  = 60 # Or flush after 60 seconds
  }
}

output "firehose_stream_name" {
  value = aws_kinesis_firehose_delivery_stream.s3_delivery_stream.name
}

output "destination_bucket" {
  value = aws_s3_bucket.data_lake_bucket.id
}
