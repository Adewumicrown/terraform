module "core" {
  source = "../modules/core"

  aws_region   = var.aws_region
  azs          = var.azs
  project_name = var.project_name
}
module "vpc" {
  source = "../modules/vpc"

  azs                  = var.azs
  vpc_cidr             = var.vpc_cidr
  project_name         = var.project_name
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}