# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example provider - in real usage you would specify your cloud provider
    # such as aws, azure, google, etc.
  }
}

# Virtual Machine resource block
resource "aws_instance" "vm" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux
  instance_type = "t2.micro"
  
  tags = {
    Name = "example-vm"
  }
}

# Output the VM ID once created
output "vm_id" {
  value = aws_instance.vm.id
  description = "The ID of the virtual machine"
}
