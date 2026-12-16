output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.main.id
}

output "public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.main.public_ip
}

output "key_pair_name" {
  description = "Name of the registered EC2 key pair"
  value       = aws_key_pair.main.key_name
}