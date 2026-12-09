module "ecs" {
  source               = "../../modules/ecs"
  project              = var.project
  environment          = var.environment
  aws_region           = "us-east-1"
  arn_ssm              = module.ssm_sec_man.arn_ssm
  arn_sec_man          = module.ssm_sec_man.arn_sec_man
  alb_listener_arn     = module.alb.alb_listener_arn
  arn_target_group     = module.alb.target_group_arns
  private_subnet_ids   = module.vpc.private_subnets
  secretmanager_secret = ""
  vpc_id               = module.vpc.vpc_id
  url_ecr              = module.ecr.url_ecr
  ssm_value            = ""
  sg_alb               = module.alb.sg_alb
}
