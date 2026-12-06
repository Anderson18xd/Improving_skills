module "rds" {
  source      = "../../modules/rds"
  project     = var.project
  environment = var.environment
  vpc_id      = module.vpc.vpc_id
  sg-ec2      = module.ec2.sg-ec2
  name_subnet = values(module.vpc.private-subnet_id)
  multi_az    = false
}