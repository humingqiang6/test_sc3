# Enterprise HCL Configuration for AWS Cloud Resources

provider "aws" {
  region = "us-gov-west-1"
}

# Organizations account
resource "aws_organizations_account" "development" {
  name  = "Development Account"
  email = "dev@example.com"

  tags = {
    Environment = "Development"
  }
}

# GuardDuty detector
resource "aws_guardduty_detector" "main" {
  enable = true

  tags = {
    Name = "Main GuardDuty Detector"
  }
}

# GuardDuty member
resource "aws_guardduty_member" "member_account" {
  account_id         = aws_organizations_account.development.id
  detector_id        = aws_guardduty_detector.main.id
  email              = "dev@example.com"
  invite             = true
  disable_email_notification = true

  tags = {
    Name = "GuardDuty Member"
  }
}

# Security Hub
resource "aws_securityhub_account" "main" {
  tags = {
    Name = "Security Hub Account"
  }
}

# WAFv2 Web ACL
resource "aws_wafv2_web_acl" "main" {
  name  = "main"
  scope = "CLOUDFRONT"

  default_action {
    allow {}
  }

  rule {
    name     = "rule-1"
    priority = 1

    override_action {
      count {}
    }

    statement {
      rate_based_statement {
        limit              = 2000
        aggregate_key_type = "IP"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "main"
      sampled_requests_enabled   = false
    }
  }

  visibility_config {
    cloudwatch_metrics_enabled = false
    metric_name                = "main"
    sampled_requests_enabled   = false
  }

  tags = {
    Name = "Main WAF Web ACL"
  }
}

# Macie member
resource "aws_macie2_member" "member" {
  account_id  = aws_organizations_account.development.id
  email       = "dev@example.com"
  status      = "ENABLED"

  tags = {
    Name = "Macie Member"
  }
}

# Macie classification job
resource "aws_macie2_classification_job" "data_classification" {
  name    = "data-classification-job"
  role_arn = aws_iam_role.macie_role.arn
  s3_job_definition {
    bucket_definitions {
      account_id = aws_organizations_account.development.id
      buckets    = [aws_s3_bucket.data_classification.arn]
    }
  }
  job_type = "ONE_TIME"

  tags = {
    Name = "Data Classification Job"
  }
}

# S3 bucket for data classification
resource "aws_s3_bucket" "data_classification" {
  bucket = "data-classification-bucket-2025"

  tags = {
    Name        = "Data Classification Bucket"
    Environment = "Production"
  }
}

# IAM role for Macie
resource "aws_iam_role" "macie_role" {
  name = "macie-service-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "macie.amazonaws.com"
        }
      }
    ]
  })
}

# IAM policy for Macie
resource "aws_iam_role_policy" "macie_policy" {
  name = "macie-service-policy"
  role = aws_iam_role.macie_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:ListBucket"
        ]
        Resource = [
          aws_s3_bucket.data_classification.arn,
          "${aws_s3_bucket.data_classification.arn}/*"
        ]
      }
    ]
  })
}

# CloudWatch log group for security events
resource "aws_cloudwatch_log_group" "security_events" {
  name              = "/aws/security-center/events"
  retention_in_days = 365

  tags = {
    Name = "Security Events Log Group"
  }
}

# CloudWatch event rule for security events
resource "aws_cloudwatch_event_rule" "security_events" {
  name        = "security-events-rule"
  description = "Capture security-related events"

  event_pattern = jsonencode({
    source = ["aws.guardduty", "aws.securityhub", "aws.macie"]
  })

  tags = {
    Name = "Security Events Rule"
  }
}

# CloudWatch event target for security events
resource "aws_cloudwatch_event_target" "security_events_target" {
  rule      = aws_cloudwatch_event_rule.security_events.name
  target_id = "SendToCloudWatchLogs"
  arn       = aws_cloudwatch_log_group.security_events.arn
}

# VPC with flow logs
resource "aws_vpc" "main" {
  cidr_block           = "10.50.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name        = "Main VPC"
    Environment = "Production"
  }
}

# Internet Gateway
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name        = "Main Internet Gateway"
    Environment = "Production"
  }
}

# Public subnet
resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.50.1.0/24"
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true

  tags = {
    Name        = "Public Subnet"
    Environment = "Production"
  }
}

# Private subnet
resource "aws_subnet" "private" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.50.2.0/24"
  availability_zone = data.aws_availability_zones.available.names[1]

  tags = {
    Name        = "Private Subnet"
    Environment = "Production"
  }
}

# Security group for web tier
resource "aws_security_group" "web_tier" {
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
    Name        = "Web Tier Security Group"
    Environment = "Production"
  }
}

# Data source for availability zones
data "aws_availability_zones" "available" {
  state = "available"
}

# KMS key for enterprise encryption
resource "aws_kms_key" "enterprise_key" {
  description             = "Enterprise encryption key"
  deletion_window_in_days = 30

  tags = {
    Name        = "Enterprise Encryption Key"
    Environment = "Production"
  }
}

# KMS alias for enterprise key
resource "aws_kms_alias" "enterprise_key_alias" {
  name          = "alias/enterprise-encryption-key"
  target_key_id = aws_kms_key.enterprise_key.key_id
}