# HCL Configuration for Multi-Region Cloud Resources

provider "aws" {
  region = "us-west-2"
  alias  = "west"
}

provider "aws" {
  region = "us-east-1"
  alias  = "east"
}

# VPC in us-west-2
resource "aws_vpc" "west_vpc" {
  provider = aws.west

  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "West VPC"
  }
}

# VPC in us-east-1
resource "aws_vpc" "east_vpc" {
  provider = aws.east

  cidr_block           = "10.1.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "East VPC"
  }
}

# Subnet in us-west-2
resource "aws_subnet" "west_subnet" {
  provider = aws.west

  vpc_id                  = aws_vpc.west_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "${aws.west.region}a"
  map_public_ip_on_launch = true

  tags = {
    Name = "West Subnet"
  }
}

# Subnet in us-east-1
resource "aws_subnet" "east_subnet" {
  provider = aws.east

  vpc_id                  = aws_vpc.east_vpc.id
  cidr_block              = "10.1.1.0/24"
  availability_zone       = "${aws.east.region}a"
  map_public_ip_on_launch = true

  tags = {
    Name = "East Subnet"
  }
}

# EC2 instance in us-west-2
resource "aws_instance" "west_instance" {
  provider = aws.west

  ami           = "ami-0c02fb55956c7d316"  # Ubuntu Server 20.04 LTS
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.west_subnet.id

  tags = {
    Name = "West Instance"
  }
}

# EC2 instance in us-east-1
resource "aws_instance" "east_instance" {
  provider = aws.east

  ami           = "ami-0c02fb55956c7d316"  # Ubuntu Server 20.04 LTS
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.east_subnet.id

  tags = {
    Name = "East Instance"
  }
}

# S3 bucket in us-west-2
resource "aws_s3_bucket" "west_bucket" {
  provider = aws.west

  bucket = "my-west-bucket-12345"

  tags = {
    Name        = "West Bucket"
    Environment = "Production"
  }
}

# S3 bucket in us-east-1
resource "aws_s3_bucket" "east_bucket" {
  provider = aws.east

  bucket = "my-east-bucket-67890"

  tags = {
    Name        = "East Bucket"
    Environment = "Production"
  }
}

# Security group in us-west-2
resource "aws_security_group" "west_sg" {
  provider = aws.west

  name_prefix = "west-"
  vpc_id      = aws_vpc.west_vpc.id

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
    Name = "West Security Group"
  }
}

# Security group in us-east-1
resource "aws_security_group" "east_sg" {
  provider = aws.east

  name_prefix = "east-"
  vpc_id      = aws_vpc.east_vpc.id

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
    Name = "East Security Group"
  }
}

# DynamoDB table with global table in both regions
resource "aws_dynamodb_table" "primary_table" {
  provider = aws.west

  name         = "my-primary-table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }

  replica {
    region_name = "us-east-1"
  }

  tags = {
    Name = "Primary DynamoDB Table"
  }
}

# CloudWatch log group in us-west-2
resource "aws_cloudwatch_log_group" "west_log_group" {
  provider = aws.west

  name              = "/aws/lambda/west-function"
  retention_in_days = 14

  tags = {
    Name = "West Log Group"
  }
}

# CloudWatch log group in us-east-1
resource "aws_cloudwatch_log_group" "east_log_group" {
  provider = aws.east

  name              = "/aws/lambda/east-function"
  retention_in_days = 14

  tags = {
    Name = "East Log Group"
  }
}

# IAM role for Lambda functions in both regions
resource "aws_iam_role" "lambda_role" {
  name = "multi-region-lambda-role"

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

# Route53 hosted zone for multi-region failover
resource "aws_route53_zone" "primary" {
  name = "example.com"

  tags = {
    Name = "Primary Hosted Zone"
  }
}

# Route53 failover records for multi-region setup
resource "aws_route53_record" "primary_west" {
  zone_id = aws_route53_zone.primary.zone_id
  name    = "api"
  type    = "A"
  ttl     = "60"

  failover_routing_policy {
    type          = "PRIMARY"
    failover      = "primary"
  }

  health_check_id = aws_route53_health_check.west_instance.id

  alias {
    name                   = aws_instance.west_instance.public_dns
    zone_id                = aws_route53_zone.primary.zone_id
    evaluate_target_health = false
  }
}

resource "aws_route53_record" "secondary_east" {
  zone_id = aws_route53_zone.primary.zone_id
  name    = "api"
  type    = "A"
  ttl     = "60"

  failover_routing_policy {
    type          = "SECONDARY"
    failover      = "secondary"
  }

  health_check_id = aws_route53_health_check.east_instance.id

  alias {
    name                   = aws_instance.east_instance.public_dns
    zone_id                = aws_route53_zone.primary.zone_id
    evaluate_target_health = false
  }
}

# Health checks for the instances
resource "aws_route53_health_check" "west_instance" {
  type = "HTTP"
  ip_address = aws_instance.west_instance.public_ip
  port = 80
  resource_path = "/health"
  failure_threshold = 3
  request_interval = 30

  tags = {
    Name = "West Instance Health Check"
  }
}

resource "aws_route53_health_check" "east_instance" {
  type = "HTTP"
  ip_address = aws_instance.east_instance.public_ip
  port = 80
  resource_path = "/health"
  failure_threshold = 3
  request_interval = 30

  tags = {
    Name = "East Instance Health Check"
  }
}