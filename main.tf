terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "example" {
  ami           = "ami-0c7217cdde317cfec"  # Amazon Linux 2 AMI
  instance_type = "t2.micro"
  
  tags = {
    Name = "Ejemplo-Terraform"
  }
}