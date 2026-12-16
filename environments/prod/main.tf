module "network" {
    source = "../../modules/network"
    vpc_cidr_block = var.vpc_cidr
    subnet_cidr_block = var.subnet_cidr
    availability_zone = var.availability_zone
    environment = var.environment
}

module "security" {
  source = "../../modules/security"
  vpc_id = module.network.vpc_id
  environment = var.environment
}

module "compute" {
  source = "../../modules/compute"
  subnet_id = module.network.subnet_id
  security_group_id = module.security.security_group_id
  environment = var.environment
  instance_type = var.instance_type
}