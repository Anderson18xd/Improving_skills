module "dynamodb" {
  source = "../../modules/dynamodb"
  project           = var.project
  environment       = var.environment
}