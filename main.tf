# Define a Terraform output for the public IP
output "public_ip" {
  description = "Public IP address"
  value       = var.public_ip # This assumes you have a variable defined for the public IP
  # In a real scenario, this would reference an actual resource like:
  # value = aws_instance.example.public_ip
}

# Define the variable for the public IP
variable "public_ip" {
  description = "Public IP address"
  type        = string
  default     = "192.0.2.1" # Example IP, replace with actual value or resource reference
}