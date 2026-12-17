module "alb" {
  source        = "../../modules/alb"
  project       = var.project
  environment   = var.environment
  vpc_id        = module.vpc.vpc_id
  subnet_ids    = module.vpc.public_subnets
  ec2_instances = []
  is_ecr        = false
}