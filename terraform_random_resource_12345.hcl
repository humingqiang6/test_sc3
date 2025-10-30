# Sample HCL configuration for cloud resources

provider "aws" {
  region = "us-west-2"
}

# Define a sample AWS instance resource
resource "aws_instance" "web_server" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI
  instance_type = "t2.micro"
  
  tags = {
    Name = "WebServer"
    Environment = "Development"
  }
}

# Define a sample security group
resource "aws_security_group" "web_sg" {
  name        = "web_security_group"
  description = "Security group for web server"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Define an AWS S3 bucket
resource "aws_s3_bucket" "example_bucket" {
  bucket = "my-example-terraform-bucket-${random_string.suffix.result}"

  tags = {
    Name        = "MyExampleTerraformBucket"
    Environment = "Dev"
  }
}

# Random string for unique bucket name
resource "random_string" "suffix" {
  length  = 8
  special = false
  upper   = false
}