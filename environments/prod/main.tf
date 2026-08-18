module "vpc" {
  source             = "../../modules/vpc"
  project_name       = var.project_name
  environment        = var.environment
  vpc_cidr           = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr
  availability_zone  = var.availability_zone
}
module "ec2" {
  source           = "../../modules/ec2"
  project_name     = var.project_name
  environment      = var.environment
  vpc_id           = module.vpc.vpc_id
  subnet_id        = module.vpc.public_subnet_id
  instance_type    = var.instance_type
  key_name         = var.key_name
  ssh_allowed_cidr = var.my_ip_cidr
}