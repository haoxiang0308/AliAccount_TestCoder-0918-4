# Define required providers
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = var.aws_region
}

# Define a variable for the AWS region
variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

# Example: Define a simple EC2 instance to get a public IP
resource "aws_instance" "example" {
  ami           = "ami-0c02fb55956c7d316" # Amazon Linux 2 AMI
  instance_type = "t2.micro"

  tags = {
    Name = "example-instance"
  }
}

# Define output for the public IP
output "public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.example.public_ip
  sensitive   = false
}

# Create a local provisioner to save the IP to a file with a random name
resource "null_resource" "save_ip_to_file" {
  triggers = {
    always_run = "${timestamp()}"
  }

  provisioner "local-exec" {
    command = <<EOT
      # Generate a random filename
      RANDOM_FILE="/workspace/public_ip_$(date +%s)_$$.txt"
      echo "${aws_instance.example.public_ip}" > "$RANDOM_FILE"
      echo "Public IP saved to: $RANDOM_FILE"
    EOT
  }

  depends_on = [aws_instance.example]
}