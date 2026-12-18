module "aws_cloudwatch_dashboard" {
  source         = "../../modules/cloudwatch_dashboard"
  project        = var.project
  environment    = var.environment
  cluster_name   = module.ecs.name_cluster
  service_name   = module.ecs.name_service
  alb_arn_suffix = module.alb.arn_alb
  sns_arn        = module.sns_alertas.arn_sns
}