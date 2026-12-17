module "sns_alertas" {
  source      = "../../modules/sns_alertas"
  project     = var.project
  environment = var.environment
  email       = var.email
}