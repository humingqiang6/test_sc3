# Advanced HCL Configuration for Cloud Resources

provider "aws" {
  region = "ap-northeast-1"
}

# EventBridge event bus
resource "aws_cloudwatch_event_bus" "main" {
  name = "main-event-bus"

  tags = {
    Name = "Main Event Bus"
  }
}

# EventBridge rule
resource "aws_cloudwatch_event_rule" "schedule_rule" {
  name                = "scheduled-rule"
  description         = "Scheduled rule for processing"
  schedule_expression = "rate(10 minutes)"

  tags = {
    Name = "Scheduled Rule"
  }
}

# EventBridge target (Lambda function)
resource "aws_cloudwatch_event_target" "lambda_target" {
  rule      = aws_cloudwatch_event_rule.schedule_rule.name
  target_id = "SendToLambda"
  arn       = aws_lambda_function.event_processor.arn
}

# Lambda function for event processing
resource "aws_lambda_function" "event_processor" {
  filename         = "lambda_function_payload.zip"
  function_name    = "event-processor"
  role             = aws_iam_role.lambda_role.arn
  handler          = "index.handler"
  runtime          = "python3.9"
  source_code_hash = filebase64sha256("lambda_function_payload.zip")

  environment {
    variables = {
      LOG_LEVEL = "INFO"
    }
  }

  tags = {
    Name = "Event Processor Lambda"
  }
}

# IAM role for Lambda
resource "aws_iam_role" "lambda_role" {
  name = "event-processor-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })
}

# IAM policy for Lambda
resource "aws_iam_role_policy" "lambda_policy" {
  name = "event-processor-policy"
  role = aws_iam_role.lambda_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ]
        Resource = "arn:aws:logs:*:*:*"
      },
      {
        Effect = "Allow"
        Action = [
          "dynamodb:DescribeTable",
          "dynamodb:GetItem",
          "dynamodb:Query",
          "dynamodb:Scan",
          "dynamodb:PutItem",
          "dynamodb:UpdateItem",
          "dynamodb:DeleteItem"
        ]
        Resource = aws_dynamodb_table.main.arn
      }
    ]
  })
}

# DynamoDB table for event data
resource "aws_dynamodb_table" "main" {
  name         = "event-data-table"
  billing_mode = "PROVISIONED"
  read_capacity = 5
  write_capacity = 5
  hash_key     = "event_id"

  attribute {
    name = "event_id"
    type = "S"
  }

  attribute {
    name = "timestamp"
    type = "N"
  }

  global_secondary_index {
    name            = "timestamp-index"
    hash_key        = "timestamp"
    projection_type = "ALL"
    read_capacity   = 5
    write_capacity  = 5
  }

  tags = {
    Name = "Event Data Table"
  }
}

# ElastiCache Redis cluster
resource "aws_elasticache_cluster" "redis_cluster" {
  cluster_id         = "redis-cluster"
  engine             = "redis"
  node_type          = "cache.t3.micro"
  num_cache_nodes    = 1
  port               = 6379
  parameter_group_name = "default.redis6.x"
  subnet_group_name  = aws_elasticache_subnet_group.main.name
  security_group_ids = [aws_security_group.elasticache_sg.id]

  tags = {
    Name = "Redis Cluster"
  }
}

# ElastiCache subnet group
resource "aws_elasticache_subnet_group" "main" {
  name       = "main-elasticache-subnet-group"
  subnet_ids = [for s in aws_subnet.private : s.id]

  tags = {
    Name = "Main ElastiCache Subnet Group"
  }
}

# Security group for ElastiCache
resource "aws_security_group" "elasticache_sg" {
  name_prefix = "elasticache-"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port       = 6379
    to_port         = 6379
    protocol        = "tcp"
    security_groups = [aws_security_group.web_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "ElastiCache Security Group"
  }
}

# API Gateway with usage plan
resource "aws_api_gateway_rest_api" "main_api" {
  name        = "main-api"
  description = "Main API Gateway"

  tags = {
    Name = "Main API Gateway"
  }
}

# API Gateway resource
resource "aws_api_gateway_resource" "api_resource" {
  rest_api_id = aws_api_gateway_rest_api.main_api.id
  parent_id   = aws_api_gateway_rest_api.main_api.root_resource_id
  path_part   = "events"
}

# API Gateway method
resource "aws_api_gateway_method" "api_method" {
  rest_api_id   = aws_api_gateway_rest_api.main_api.id
  resource_id   = aws_api_gateway_resource.api_resource.id
  http_method   = "GET"
  authorization = "COGNITO_USER_POOLS"
  authorizer_id = aws_api_gateway_authorizer.cognito_auth.id
}

# Cognito User Pool
resource "aws_cognito_user_pool" "main_pool" {
  name = "main-user-pool"

  tags = {
    Name = "Main User Pool"
  }
}

# Cognito User Pool Client
resource "aws_cognito_user_pool_client" "main_client" {
  name                = "main-client"
  user_pool_id        = aws_cognito_user_pool.main_pool.id
  generate_secret     = true
  explicit_auth_flows = ["ADMIN_NO_SRP_AUTH"]

  tags = {
    Name = "Main User Pool Client"
  }
}

# API Gateway Authorizer
resource "aws_api_gateway_authorizer" "cognito_auth" {
  name          = "cognito-authorizer"
  rest_api_id   = aws_api_gateway_rest_api.main_api.id
  type          = "COGNITO_USER_POOLS"
  provider_arns = [aws_cognito_user_pool.main_pool.arn]
}

# VPC
resource "aws_vpc" "main" {
  cidr_block           = "10.10.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "Main VPC"
  }
}

# Private subnets
resource "aws_subnet" "private" {
  count                   = 2
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.10.${count.index + 1}.0/24"
  availability_zone       = data.aws_availability_zones.available.names[count.index]

  tags = {
    Name = "Private Subnet ${count.index + 1}"
  }
}

# Security group for web access
resource "aws_security_group" "web_sg" {
  name_prefix = "web-"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Web Security Group"
  }
}

# Data source for availability zones
data "aws_availability_zones" "available" {
  state = "available"
}

# CloudWatch alarm
resource "aws_cloudwatch_metric_alarm" "high_cpu_alarm" {
  alarm_name          = "high-cpu-utilization"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = "120"
  statistic           = "Average"
  threshold           = "80"
  alarm_description   = "This metric monitors high CPU utilization"

  alarm_actions = [
    aws_sns_topic.notifications.arn
  ]
}

# SNS topic for notifications
resource "aws_sns_topic" "notifications" {
  name = "alarms-topic"

  tags = {
    Name = "Alarms Topic"
  }
}