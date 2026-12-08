locals {
  cidr            = "10.2.0.0/16"
  azs             = ["us-east-1a", "us-east-1b", ]
  public_subnets  = ["10.2.1.0/24", "10.2.2.0/24"]
  private_subnets = ["10.2.101.0/24", "10.2.102.0/24"]
}

module "vpc" {
  source   = "terraform-aws-modules/vpc/aws"

  name = "vpc-${var.project}-${var.environment}"
  cidr = local.cidr

  azs                  = local.azs
  private_subnets      = local.private_subnets
  public_subnets       = local.public_subnets
  enable_nat_gateway   = true
  enable_vpn_gateway   = true
  single_nat_gateway   = true
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Terraform   = "true"
    Name        = "vpc-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}
