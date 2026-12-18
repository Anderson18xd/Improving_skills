module "cloudwatch" {
  source         = "../../modules/cloudwatch"
  project        = var.project
  environment    = var.environment
  alb_arn_suffix = module.alb.arn_alb
  sns_arn        = module.sns_alertas.arn_sns
  cluster_name   = module.ecs.name_cluster
  service_name   = module.ecs.name_service
}
