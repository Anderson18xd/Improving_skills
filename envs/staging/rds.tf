module "rds" {
  source      = "../../modules/rds"
  project     = var.project
  environment = var.environment
  vpc_id      = module.vpc.vpc_id
  name_subnet = module.vpc.private_subnets
  sg-ec2      = module.asg.sg_ec2
  multi_az    = true
}