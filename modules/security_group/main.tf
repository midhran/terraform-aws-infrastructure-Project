resource "aws_security_group" "main" {
  name        = "Terraform-DevOps-SG"
  description = "Security group managed by Terraform"
  vpc_id      = var.vpc_id

  tags = {
    Name = "Terraform-DevOps-SG"
  }
}

resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.main.id

  description = "Allow SSH from my IP"
  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 22
  to_port     = 22
  ip_protocol = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "all_outbound" {
  security_group_id = aws_security_group.main.id

  description = "Allow all outbound traffic"
  cidr_ipv4   = "0.0.0.0/0"
  ip_protocol = "-1"
}
