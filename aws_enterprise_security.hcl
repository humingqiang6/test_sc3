# Enterprise Security HCL Configuration for AWS Cloud Resources

provider "aws" {
  region = "us-gov-east-1"
}

# Detective member
resource "aws_detective_member" "main" {
  account_id     = aws_organizations_account.security.id
  graph_arn      = aws_detective_graph.main.arn
  email          = "security@example.com"
  message        = "Welcome to Detective"

  tags = {
    Name = "Detective Member"
  }
}

# Detective graph
resource "aws_detective_graph" "main" {
  tags = {
    Name = "Main Detective Graph"
  }
}

# Detective organization admin
resource "aws_detective_organization_admin" "main" {
  account_id = aws_organizations_account.security.id
}

# Organizations account for security
resource "aws_organizations_account" "security" {
  name  = "Security Account"
  email = "security@example.com"

  tags = {
    Environment = "Security"
  }
}

# Audit Manager framework
resource "aws_auditmanager_framework" "sox" {
  name         = "SOX Compliance Framework"
  description  = "Framework for SOX compliance"
  type         = "Standard"
  control_sets {
    name = "Access Controls"
    controls {
      id = "example-control-id"
    }
  }

  tags = {
    Name = "SOX Compliance Framework"
  }
}

# Access Analyzer analyzer
resource "aws_accessanalyzer_analyzer" "main" {
  analyzer_name = "main-analyzer"
  type          = "ACCOUNT"

  tags = {
    Name = "Main Access Analyzer"
  }
}

# CloudTrail with advanced security features
resource "aws_cloudtrail" "advanced" {
  name                          = "advanced-security-trail"
  s3_bucket_name                = aws_s3_bucket.security_logs.bucket
  include_global_service_events = true
  is_multi_region_trail         = true
  enable_log_file_validation    = true
  cloud_watch_logs_group_arn    = "${aws_cloudwatch_log_group.security_trail.arn}:*"
  cloud_watch_logs_role_arn     = aws_iam_role.cloudtrail_cloudwatch_role.arn
  kms_key_id                    = aws_kms_key.security_logs.arn
  enable_logging                = true

  event_selector {
    read_write_type           = "All"
    include_management_events = true

    data_resource {
      type = "AWS::S3::Object"
      values = [
        "arn:aws:s3:::${aws_s3_bucket.security_logs.bucket}/",
      ]
    }
  }

  tags = {
    Name = "Advanced Security Trail"
  }
}

# S3 bucket for security logs
resource "aws_s3_bucket" "security_logs" {
  bucket = "security-logs-bucket-2025"

  tags = {
    Name        = "Security Logs Bucket"
    Environment = "Security"
  }
}

# CloudWatch log group for security trail
resource "aws_cloudwatch_log_group" "security_trail" {
  name              = "/aws/cloudtrail/security-trail"
  retention_in_days = 365

  tags = {
    Name = "Security Trail Log Group"
  }
}

# IAM role for CloudTrail to CloudWatch
resource "aws_iam_role" "cloudtrail_cloudwatch_role" {
  name = "cloudtrail-cloudwatch-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "cloudtrail.amazonaws.com"
        }
      }
    ]
  })
}

# IAM policy for CloudTrail to CloudWatch
resource "aws_iam_role_policy" "cloudtrail_cloudwatch_policy" {
  name = "cloudtrail-cloudwatch-policy"
  role = aws_iam_role.cloudtrail_cloudwatch_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ],
        Resource = aws_cloudwatch_log_group.security_trail.arn
      }
    ]
  })
}

# KMS key for security logs encryption
resource "aws_kms_key" "security_logs" {
  description             = "KMS key for security logs encryption"
  deletion_window_in_days = 30

  tags = {
    Name        = "Security Logs Encryption KMS Key"
    Environment = "Security"
  }
}

# KMS alias for security logs key
resource "aws_kms_alias" "security_logs_alias" {
  name          = "alias/security-logs-encryption-key"
  target_key_id = aws_kms_key.security_logs.key_id
}

# VPC with flow logs for security monitoring
resource "aws_vpc" "security" {
  cidr_block           = "10.70.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name        = "Security VPC"
    Environment = "Security"
  }
}

# Internet Gateway
resource "aws_internet_gateway" "security" {
  vpc_id = aws_vpc.security.id

  tags = {
    Name        = "Security Internet Gateway"
    Environment = "Security"
  }
}

# Public subnet
resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.security.id
  cidr_block              = "10.70.1.0/24"
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true

  tags = {
    Name        = "Security Public Subnet"
    Environment = "Security"
  }
}

# Private subnet
resource "aws_subnet" "private" {
  vpc_id            = aws_vpc.security.id
  cidr_block        = "10.70.2.0/24"
  availability_zone = data.aws_availability_zones.available.names[1]

  tags = {
    Name        = "Security Private Subnet"
    Environment = "Security"
  }
}

# Security group for security monitoring
resource "aws_security_group" "security_monitoring" {
  name_prefix = "security-"
  vpc_id      = aws_vpc.security.id

  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "Security Monitoring Security Group"
    Environment = "Security"
  }
}

# VPC Flow Logs for security monitoring
resource "aws_flow_log" "security_flow_log" {
  iam_role_arn    = aws_iam_role.flow_log_role.arn
  log_destination = aws_cloudwatch_log_group.flow_log_group.arn
  traffic_type    = "ALL"
  vpc_id          = aws_vpc.security.id

  tags = {
    Name = "Security VPC Flow Log"
  }
}

# IAM role for VPC Flow Logs
resource "aws_iam_role" "flow_log_role" {
  name = "security-vpc-flow-log-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "vpc-flow-logs.amazonaws.com"
        }
      }
    ]
  })
}

# CloudWatch log group for flow logs
resource "aws_cloudwatch_log_group" "flow_log_group" {
  name              = "/aws/vpc/security-flowlogs"
  retention_in_days = 365

  tags = {
    Name = "Security VPC Flow Log Group"
  }
}

# Data source for availability zones
data "aws_availability_zones" "available" {
  state = "available"
}