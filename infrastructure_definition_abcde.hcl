# HCL Configuration for Cloud Infrastructure

# Provider configuration
provider "aws" {
  region = "eu-west-1"
}

# S3 Bucket for static website hosting
resource "aws_s3_bucket" "website" {
  bucket = "my-website-bucket-12345"

  website {
    index_document = "index.html"
    error_document = "error.html"
  }

  tags = {
    Name        = "website-bucket"
    Environment = "production"
  }
}

# IAM user for deployment
resource "aws_iam_user" "deployer" {
  name = "web-deployer"

  tags = {
    Name = "Web Deployer User"
  }
}

# IAM policy for S3 access
resource "aws_iam_user_policy" "s3_access" {
  name = "s3-access-policy"
  user = aws_iam_user.deployer.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
          "s3:ListBucket"
        ]
        Resource = [
          aws_s3_bucket.website.arn,
          "${aws_s3_bucket.website.arn}/*"
        ]
      }
    ]
  })
}

# RDS instance for database
resource "aws_db_instance" "main_db" {
  identifier             = "main-database"
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"
  allocated_storage      = 20
  storage_type           = "gp2"
  username               = "admin"
  password               = "password123"
  publicly_accessible    = false
  vpc_security_group_ids = [aws_security_group.db_sg.id]
  db_subnet_group_name   = aws_db_subnet_group.main.name

  tags = {
    Name = "Main Database"
  }
}

# Security group for database
resource "aws_security_group" "db_sg" {
  name_prefix = "db-"
  description = "Security group for database"

  ingress {
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# DB subnet group
resource "aws_db_subnet_group" "main" {
  name       = "main-db-subnet-group"
  subnet_ids = [for s in aws_subnet.private : s.id]

  tags = {
    Name = "Main DB Subnet Group"
  }
}

# VPC for the database
resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "Main VPC"
  }
}

# Private subnets for database
resource "aws_subnet" "private" {
  count                   = 2
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.${count.index + 1}.0/24"
  availability_zone       = data.aws_availability_zones.available.names[count.index]

  tags = {
    Name = "Private Subnet ${count.index + 1}"
  }
}

# Data source to get availability zones
data "aws_availability_zones" "available" {
  state = "available"
}