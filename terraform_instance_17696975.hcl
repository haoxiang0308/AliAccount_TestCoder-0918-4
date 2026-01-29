# Terraform configuration for multiple EC2 instances

variable "instance_count" {
  description = "Number of instances to create"
  type        = number
  default     = 3
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI ID for the instances"
  type        = string
  default     = "ami-0c55b159cbfafe1f0"
}

variable "tags" {
  description = "Tags to apply to all instances"
  type        = map(string)
  default = {
    Environment = "production"
    ManagedBy   = "terraform"
  }
}

resource "aws_instance" "web" {
  count = var.instance_count

  ami           = var.ami_id
  instance_type = var.instance_type

  tags = merge(var.tags, {
    Name = "web-instance-${count.index + 1}"
  })
}

output "instance_ids" {
  description = "List of created instance IDs"
  value       = aws_instance.web[*].id
}

output "instance_public_ips" {
  description = "List of public IPs for created instances"
  value       = aws_instance.web[*].public_ip
}
