provider "aws" {
  region = var.region
}

module "vpc" {
  source = "../../modules/vpc"

  vpc_name = "banking-dev-vpc"
  vpc_cidr = var.vpc_cidr

  public_subnets = {
    public-1 = "10.0.1.0/24"
    public-2 = "10.0.2.0/24"
  }

  private_subnets = {
    private-1 = "10.0.3.0/24"
    private-2 = "10.0.4.0/24"
  }
}

module "security" {
  source = "../../modules/security"

  vpc_id = module.vpc.vpc_id
  my_ip  = var.my_ip
}

module "rds" {
  source = "../../modules/rds"

  private_subnet_ids = module.vpc.private_subnet_ids
  rds_sg_id          = module.security.rds_sg_id

  db_name     = var.db_name
  db_user     = var.db_user
  db_password = var.db_password
}