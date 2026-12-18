module "budget" {
  source      = "../../modules/budgets"
  project     = var.project
  environment = var.environment
  email       = var.email
}
