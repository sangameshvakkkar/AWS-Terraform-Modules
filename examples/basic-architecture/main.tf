module "networking" {
  source = "../../modules/networking"

  vpc_cidr           = var.vpc_cidr
  vpc_name           = var.vpc_name
  public_subnet_cidr = var.public_subnet_cidr
  public_subnet_name = var.public_subnet_name
  common_tags        = var.common_tags
}

module "compute" {
  source = "../../modules/compute"

  vpc_id        = module.networking.vpc_id
  subnet_id     = module.networking.public_subnet_id
  instance_type = var.instance_type
  my_ip         = var.my_ip
  project_name  = var.project_name
  common_tags   = var.common_tags
}
