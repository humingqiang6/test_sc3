# Final HCL Configuration for Cloud Resources

provider "aws" {
  region = "me-south-1"
}

# Backup vault
resource "aws_backup_vault" "main" {
  name        = "main-backup-vault"
  kms_key_arn = aws_kms_key.backup_key.arn

  tags = {
    Name = "Main Backup Vault"
  }
}

# KMS key for backup encryption
resource "aws_kms_key" "backup_key" {
  description             = "KMS key for backup encryption"
  deletion_window_in_days = 7

  tags = {
    Name = "Backup Encryption KMS Key"
  }
}

# KMS alias
resource "aws_kms_alias" "backup_key_alias" {
  name          = "alias/backup-encryption-key"
  target_key_id = aws_kms_key.backup_key.key_id
}

# Backup plan
resource "aws_backup_plan" "daily_plan" {
  name = "daily-backup-plan"

  rule {
    rule_name         = "daily-backup-rule"
    target_vault_name = aws_backup_vault.main.name
    schedule          = "cron(0 2 ? * * *)"
  }
}

# Backup selection
resource "aws_backup_selection" "ec2_selection" {
  name         = "ec2-backup-selection"
  plan_id      = aws_backup_plan.daily_plan.id
  iam_role_arn = aws_iam_role.backup_role.arn

  resources = [
    aws_instance.main.arn
  ]
}

# IAM role for backup
resource "aws_iam_role" "backup_role" {
  name = "backup-service-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "backup.amazonaws.com"
        }
      }
    ]
  })
}

# IAM policy for backup
resource "aws_iam_role_policy" "backup_policy" {
  name = "backup-service-policy"
  role = aws_iam_role.backup_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "ec2:CreateSnapshot",
          "ec2:CreateTags",
          "ec2:DeleteSnapshot",
          "ec2:DescribeSnapshots",
          "ec2:DescribeVolumeAttribute",
          "ec2:DescribeVolumes",
          "ec2:ListTags"
        ]
        Resource = "*"
      },
      {
        Effect = "Allow"
        Action = [
          "kms:CreateGrant",
          "kms:ListGrants",
          "kms:RevokeGrant"
        ]
        Resource = aws_kms_key.backup_key.arn
      }
    ]
  })
}

# EC2 instance with backup tag
resource "aws_instance" "main" {
  ami           = "ami-0c02fb55956c7d316"  # Ubuntu Server 20.04 LTS
  instance_type = "t3.small"
  subnet_id     = aws_subnet.private.id

  tags = {
    Name        = "Main Instance"
    Environment = "Production"
    Backup      = "daily"
  }
}

# S3 bucket for storing backup reports
resource "aws_s3_bucket" "backup_reports" {
  bucket = "backup-reports-bucket-2025"

  tags = {
    Name        = "Backup Reports Bucket"
    Environment = "Production"
  }
}

# S3 bucket policy for backup service
resource "aws_s3_bucket_policy" "backup_reports_policy" {
  bucket = aws_s3_bucket.backup_reports.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "AllowAWSBackup"
        Effect = "Allow"
        Principal = {
          Service = "backup.amazonaws.com"
        }
        Action   = "s3:GetBucketAcl"
        Resource = aws_s3_bucket.backup_reports.arn
      },
      {
        Sid    = "AllowAWSBackupPutObject"
        Effect = "Allow"
        Principal = {
          Service = "backup.amazonaws.com"
        }
        Action   = "s3:PutObject"
        Resource = "${aws_s3_bucket.backup_reports.arn}/*"
      }
    ]
  })
}

# CloudTrail trail
resource "aws_cloudtrail" "main_trail" {
  name                          = "main-trail"
  s3_bucket_name                = aws_s3_bucket.cloudtrail_logs.bucket
  include_global_service_events = true
  is_multi_region_trail         = true
  enable_log_file_validation    = true
  kms_key_id                    = aws_kms_key.cloudtrail_key.arn

  event_selector {
    read_write_type           = "All"
    include_management_events = true

    data_resource {
      type = "AWS::S3::Object"
      values = [
        "arn:aws:s3:::${aws_s3_bucket.backup_reports.bucket}/",
        "arn:aws:s3:::${aws_s3_bucket.cloudtrail_logs.bucket}/"
      ]
    }
  }
}

# S3 bucket for CloudTrail logs
resource "aws_s3_bucket" "cloudtrail_logs" {
  bucket = "cloudtrail-logs-bucket-2025"

  tags = {
    Name        = "CloudTrail Logs Bucket"
    Environment = "Production"
  }
}

# KMS key for CloudTrail encryption
resource "aws_kms_key" "cloudtrail_key" {
  description             = "KMS key for CloudTrail encryption"
  deletion_window_in_days = 7

  tags = {
    Name = "CloudTrail Encryption KMS Key"
  }
}

# KMS alias for CloudTrail
resource "aws_kms_alias" "cloudtrail_key_alias" {
  name          = "alias/cloudtrail-encryption-key"
  target_key_id = aws_kms_key.cloudtrail_key.key_id
}

# Config configuration recorder
resource "aws_config_configuration_recorder" "main" {
  name     = "main-recorder"
  role_arn = aws_iam_role.config_role.arn

  recording_group {
    all_supported                 = true
    include_global_resource_types = true
  }
}

# Config delivery channel
resource "aws_config_delivery_channel" "main" {
  name           = "main-delivery-channel"
  s3_bucket_name = aws_s3_bucket.config_logs.bucket
  sns_topic_arn  = aws_sns_topic.config_notifications.arn
}

# S3 bucket for Config logs
resource "aws_s3_bucket" "config_logs" {
  bucket = "config-logs-bucket-2025"

  tags = {
    Name        = "Config Logs Bucket"
    Environment = "Production"
  }
}

# SNS topic for Config notifications
resource "aws_sns_topic" "config_notifications" {
  name = "config-notifications"

  tags = {
    Name = "Config Notifications Topic"
  }
}

# IAM role for Config
resource "aws_iam_role" "config_role" {
  name = "config-service-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "config.amazonaws.com"
        }
      }
    ]
  })
}

# IAM policy for Config
resource "aws_iam_role_policy" "config_policy" {
  name = "config-service-policy"
  role = aws_iam_role.config_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:PutObject",
          "s3:GetBucketAcl"
        ],
        Resource = [
          "${aws_s3_bucket.config_logs.arn}/*",
          aws_s3_bucket.config_logs.arn
        ]
      },
      {
        Effect = "Allow"
        Action = [
          "sns:Publish"
        ],
        Resource = aws_sns_topic.config_notifications.arn
      }
    ]
  })
}

# VPC
resource "aws_vpc" "main" {
  cidr_block           = "10.30.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "Main VPC"
  }
}

# Private subnet
resource "aws_subnet" "private" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.30.1.0/24"
  availability_zone       = data.aws_availability_zones.available.names[0]

  tags = {
    Name = "Private Subnet"
  }
}

# Security group
resource "aws_security_group" "main_sg" {
  name_prefix = "main-"
  vpc_id      = aws_vpc.main.id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Main Security Group"
  }
}

# Data source for availability zones
data "aws_availability_zones" "available" {
  state = "available"
}