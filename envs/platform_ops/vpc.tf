data "aws_availability_zones" "available" {
  state = "available"
}

locals {
  cidr            = "10.3.0.0/16"
  public_subnets  = ["10.3.1.0/24", "10.3.2.0/24"]
  private_subnets = ["10.3.3.0/24", "10.3.4.0/24"]
}
module "vpc" {
  source = "terraform-aws-modules/vpc/aws"

  name = "vpc-${var.project}-${var.environment}"
  cidr = local.cidr

  azs                  = slice(data.aws_availability_zones.available.names, 0, 2)
  public_subnets       = local.public_subnets
  private_subnets      = local.private_subnets
  enable_dns_support   = true
  enable_dns_hostnames = true
  enable_nat_gateway   = true

  single_nat_gateway = true
  tags = {
    Name        = "vpc-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}