output "public_ip" {
  value = aws_instance.example.public_ip
  description = "IP pública de la instancia"
}

output "instance_id" {
  value = aws_instance.example.id
  description = "ID de la instancia"
}