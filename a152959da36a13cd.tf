# Terraform configuration for a virtual machine
terraform {
  required_providers {
    # Example provider - in real usage, you would specify your cloud provider
    # like aws, azure, google, etc.
  }
}

# Example virtual machine resource (using null_resource as a placeholder
# since no specific provider is mentioned)
resource "null_resource" "virtual_machine" {
  # This is a placeholder resource
  # In a real scenario, this would be something like:
  # resource "aws_instance" "web" {
  #   ami           = "ami-0c55b159cbfafe1d0"
  #   instance_type = "t2.micro"
  # }
  
  triggers = {
    # This ensures the resource is recreated on each apply
    always_run = "${timestamp()}"
  }
  
  provisioner "local-exec" {
    command = "echo 'Virtual machine resource created'"
  }
}

# Output the resource ID
output "vm_id" {
  value = null_resource.virtual_machine.id
}