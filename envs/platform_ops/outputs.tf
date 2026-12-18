output "arn_rol_oidc" {
  value = module.oidc.arn_oicd
}

output "dashboard_name" {
  value = module.aws_cloudwatch_dashboard.dashboard_name
}

output "arn_sns_alertas" {
  value = module.sns_alertas.arn_sns
}