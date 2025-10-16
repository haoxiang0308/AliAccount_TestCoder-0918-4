# Terraform configuration for a virtual machine

resource "aws_instance" "web_server" {
  ami           = "ami-0c02fb55956c7d316"  # Amazon Linux 2 AMI
  instance_type = "t3.micro"
  
  tags = {
    Name = "web-server"
  }
}