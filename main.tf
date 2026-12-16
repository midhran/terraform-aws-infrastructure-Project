
module "vpc" {
  source = "./modules/vpc"

  vpc_cidr = var.vpc_cidr
  vpc_name = var.vpc_name
}

module "subnet" {
  source = "./modules/subnet"

  vpc_id              = module.vpc.vpc_id
  public_subnet_cidr  = "10.0.1.0/24"
  private_subnet_cidr = "10.0.2.0/24"
  availability_zone   = "us-west-1a"
}

module "internet_gateway" {
  source = "./modules/internet_gateway"

  vpc_id = module.vpc.vpc_id
}

module "route_table" {
  source = "./modules/route_table"

  vpc_id           = module.vpc.vpc_id
  igw_id           = module.internet_gateway.igw_id
  public_subnet_id = module.subnet.public_subnet_id
}

module "security_group" {
  source = "./modules/security_group"

  vpc_id = module.vpc.vpc_id
}

module "ec2" {
  source = "./modules/ec2"

  subnet_id         = module.subnet.public_subnet_id
  security_group_id = module.security_group.security_group_id

  key_name        = "terraform-devops-key"
  public_key_path = pathexpand("~/.ssh/terraform-devops-key.pub")
}
