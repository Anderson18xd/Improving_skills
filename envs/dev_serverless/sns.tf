module "sns" {
  source = "../../modules/sns"
  project = var.project
  environment = var.environment
}