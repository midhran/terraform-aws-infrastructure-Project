
output "vpc_id" {
  description = "ID of the VPC created"
  value       = module.vpc.vpc_id
}

output "vpc_cidr" {
  description = "CIDR block of the VPC"
  value       = module.vpc.vpc_cidr
}

output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = module.subnet.public_subnet_id
}

output "private_subnet_id" {
  description = "ID of the private subnet"
  value       = module.subnet.private_subnet_id
}

output "security_group_id" {
  description = "ID of the created Security Group"
  value       = module.security_group.security_group_id
}

output "security_group_name" {
  description = "Name of the created Security Group"
  value       = module.security_group.security_group_name
}
output "ec2_instance_id" {
  description = "ID of the EC2 instance"
  value       = module.ec2.instance_id
}

output "ec2_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = module.ec2.public_ip
}