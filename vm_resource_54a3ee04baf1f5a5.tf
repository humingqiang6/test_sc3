# Terraform Virtual Machine Resource
# Provider: AWS EC2

resource "aws_instance" "vm" {
  ami           = "ami-0c55b159cbfafe1f0"  # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"

  tags = {
    Name        = "terraform-vm"
    Environment = "development"
  }

  root_block_device {
    volume_size = 20
    volume_type = "gp2"
  }
}

output "vm_public_ip" {
  value       = aws_instance.vm.public_ip
  description = "Public IP address of the virtual machine"
}

output "vm_id" {
  value       = aws_instance.vm.id
  description = "Instance ID of the virtual machine"
}
