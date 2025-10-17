# Terraform configuration for a virtual machine
terraform {
  required_providers {
    # Example provider - this would need to be configured based on your cloud provider
    # For example, aws, azurerm, google, etc.
  }
}

# Example virtual machine resource (using aws as an example)
# Note: This is a template that would need actual provider configuration
resource "aws_instance" "example_vm" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"                # Free tier eligible instance type

  tags = {
    Name = "example-vm"
  }
}