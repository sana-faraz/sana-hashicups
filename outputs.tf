output "public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.sana_hashicups.public_ip
}