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
    apigateway       = "http://127.0.0.1:4566"
    cloudwatchevents = "http://127.0.0.1:4566"
    dynamodb         = "http://127.0.0.1:4566"
    iam              = "http://127.0.0.1:4566"
    lambda           = "http://127.0.0.1:4566"
    logs             = "http://127.0.0.1:4566"
    s3               = "http://127.0.0.1:4566"
    stepfunctions    = "http://127.0.0.1:4566"
  }
}

# ========================================================
# 1. STORAGE & DATABASE LAYER (S3 + DYNAMODB)
# ========================================================

resource "aws_s3_bucket" "receipts_bucket" {
  bucket        = "day30-capstone-order-receipts"
  force_destroy = true
}

resource "aws_dynamodb_table" "orders_table" {
  name         = "day30-capstone-orders"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "OrderId"

  attribute {
    name = "OrderId"
    type = "S"
  }
}

# ========================================================
# 2. EVENT BUS LAYER (EVENTBRIDGE)
# ========================================================

resource "aws_cloudwatch_event_bus" "capstone_bus" {
  name = "day30-capstone-bus"
}

# ========================================================
# 3. SERVERLESS COMPUTE LAYER (INGEST & FULFILL LAMBDAS)
# ========================================================

data "archive_file" "ingest_zip" {
  type        = "zip"
  source_file = "ingest.py"
  output_path = "ingest.zip"
}

data "archive_file" "fulfill_zip" {
  type        = "zip"
  source_file = "fulfill.py"
  output_path = "fulfill.zip"
}

resource "aws_iam_role" "lambda_exec_role" {
  name = "day30_capstone_lambda_role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "lambda.amazonaws.com" }
    }]
  })
}

resource "aws_iam_role_policy" "lambda_permissions" {
  name = "day30_capstone_lambda_policy"
  role = aws_iam_role.lambda_exec_role.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = ["events:PutEvents"]
        Resource = aws_cloudwatch_event_bus.capstone_bus.arn
      },
      {
        Effect   = "Allow"
        Action   = ["dynamodb:PutItem"]
        Resource = aws_dynamodb_table.orders_table.arn
      },
      {
        Effect   = "Allow"
        Action   = ["s3:PutObject"]
        Resource = "${aws_s3_bucket.receipts_bucket.arn}/*"
      },
      {
        Effect   = "Allow"
        Action   = ["logs:CreateLogGroup", "logs:CreateLogStream", "logs:PutLogEvents"]
        Resource = "arn:aws:logs:*:*:*"
      }
    ]
  })
}

resource "aws_lambda_function" "ingest_fn" {
  filename         = data.archive_file.ingest_zip.output_path
  function_name    = "day30-order-ingest"
  role             = aws_iam_role.lambda_exec_role.arn
  handler          = "ingest.lambda_handler"
  source_code_hash = data.archive_file.ingest_zip.output_base64sha256
  runtime          = "python3.12"

  environment {
    variables = {
      EVENT_BUS_NAME = aws_cloudwatch_event_bus.capstone_bus.name
    }
  }
}

resource "aws_lambda_function" "fulfill_fn" {
  filename         = data.archive_file.fulfill_zip.output_path
  function_name    = "day30-order-fulfill"
  role             = aws_iam_role.lambda_exec_role.arn
  handler          = "fulfill.lambda_handler"
  source_code_hash = data.archive_file.fulfill_zip.output_base64sha256
  runtime          = "python3.12"

  environment {
    variables = {
      ORDERS_TABLE    = aws_dynamodb_table.orders_table.name
      RECEIPTS_BUCKET = aws_s3_bucket.receipts_bucket.id
    }
  }
}

# ========================================================
# 4. ORCHESTRATION LAYER (STEP FUNCTIONS + EVENTBRIDGE RULE)
# ========================================================

resource "aws_iam_role" "sfn_role" {
  name = "day30_capstone_sfn_role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "stepfunctions.amazonaws.com" }
    }]
  })
}

resource "aws_iam_role_policy" "sfn_invoke_lambda" {
  name = "day30_sfn_invoke_fulfill"
  role = aws_iam_role.sfn_role.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["lambda:InvokeFunction"]
      Resource = aws_lambda_function.fulfill_fn.arn
    }]
  })
}

resource "aws_sfn_state_machine" "fulfillment_workflow" {
  name     = "day30-order-fulfillment-workflow"
  role_arn = aws_iam_role.sfn_role.arn

  definition = jsonencode({
    Comment = "Capstone Order Fulfillment Workflow"
    StartAt = "FulfillAndArchiveOrder"
    States = {
      FulfillAndArchiveOrder = {
        Type     = "Task"
        Resource = aws_lambda_function.fulfill_fn.arn
        End      = true
      }
    }
  })
}

resource "aws_iam_role" "eb_sfn_role" {
  name = "day30_eb_trigger_sfn_role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "events.amazonaws.com" }
    }]
  })
}

resource "aws_iam_role_policy" "eb_start_sfn" {
  name = "day30_eb_start_execution"
  role = aws_iam_role.eb_sfn_role.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["states:StartExecution"]
      Resource = aws_sfn_state_machine.fulfillment_workflow.arn
    }]
  })
}

resource "aws_cloudwatch_event_rule" "order_created_rule" {
  name           = "day30-route-order-created"
  event_bus_name = aws_cloudwatch_event_bus.capstone_bus.name

  event_pattern = jsonencode({
    source      = ["capstone.orders"]
    detail-type = ["OrderCreated"]
  })
}
resource "aws_cloudwatch_event_target" "sfn_target" {
  rule           = aws_cloudwatch_event_rule.order_created_rule.name
  event_bus_name = aws_cloudwatch_event_bus.capstone_bus.name
  target_id      = "StartFulfillmentWorkflow"
  arn            = aws_sfn_state_machine.fulfillment_workflow.arn
  role_arn       = aws_iam_role.eb_sfn_role.arn
}

# ========================================================
# 5. API GATEWAY INGESTION ENDPOINT (REST API v1)
# ========================================================

resource "aws_api_gateway_rest_api" "capstone_api" {
  name = "day30-capstone-orders-api"
}

resource "aws_api_gateway_resource" "orders_resource" {
  rest_api_id = aws_api_gateway_rest_api.capstone_api.id
  parent_id   = aws_api_gateway_rest_api.capstone_api.root_resource_id
  path_part   = "orders"
}

resource "aws_api_gateway_method" "post_order" {
  rest_api_id   = aws_api_gateway_rest_api.capstone_api.id
  resource_id   = aws_api_gateway_resource.orders_resource.id
  http_method   = "POST"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "ingest_integration" {
  rest_api_id             = aws_api_gateway_rest_api.capstone_api.id
  resource_id             = aws_api_gateway_resource.orders_resource.id
  http_method             = aws_api_gateway_method.post_order.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.ingest_fn.invoke_arn
}

resource "aws_api_gateway_deployment" "api_deployment" {
  rest_api_id = aws_api_gateway_rest_api.capstone_api.id

  triggers = {
    redeployment = sha1(jsonencode([
      aws_api_gateway_resource.orders_resource.id,
      aws_api_gateway_method.post_order.id,
      aws_api_gateway_integration.ingest_integration.id,
    ]))
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_api_gateway_stage" "prod_stage" {
  deployment_id = aws_api_gateway_deployment.api_deployment.id
  rest_api_id   = aws_api_gateway_rest_api.capstone_api.id
  stage_name    = "prod"
}

resource "aws_lambda_permission" "allow_apigw" {
  statement_id  = "AllowAPIGatewayInvokeIngest"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.ingest_fn.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.capstone_api.execution_arn}/*/*"
}

output "capstone_api_endpoint" {
  value = "http://localhost:4566/restapis/${aws_api_gateway_rest_api.capstone_api.id}/prod/_user_request_/orders"
}
