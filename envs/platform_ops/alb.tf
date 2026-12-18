module "alb" {
  source        = "../../modules/alb"
  ec2_instances = ""
  subnet_ids    = module.vpc.public_subnets
  is_ecr        = true
  vpc_id        = module.vpc.vpc_id
  project       = var.project
  environment   = var.environment
}