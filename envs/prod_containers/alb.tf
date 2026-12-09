module "alb" {
  source        = "../../modules/alb"
  project       = var.project
  environment   = var.environment
  subnet_ids    = module.vpc.public_subnets
  vpc_id        = module.vpc.vpc_id
  ec2_instances = module.ec2.id_ec2
  is_ecr        = true
}
