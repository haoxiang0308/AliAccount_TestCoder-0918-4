# Terraform configuration for a virtual machine
terraform {
  required_version = ">= 0.12"
}

# Virtual machine resource configuration
resource "aws_instance" "web_server" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"
  
  tags = {
    Name = "web-server-instance"
  }
}

# Additional VM with custom configurations
resource "aws_instance" "app_server" {
  ami             = "ami-0c55b159cbfafe1d0"
  instance_type   = "t2.small"
  key_name        = "my-key-pair"
  security_groups = ["web-servers"]
  
  tags = {
    Name = "app-server"
  }
}
