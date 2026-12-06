module "asg" {
  source               = "../../modules/asg"
  project              = var.project
  environment          = var.environment
  vpc_id               = module.vpc.vpc_id
  sg_alb               = module.alb.sg_alb
  iam_instance_profile = module.iam.name_instance_profile
  target_group_arns    = [module.alb.target_group_arns]
  private_subnets      = module.vpc.private_subnets
}