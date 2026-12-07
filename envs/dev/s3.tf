module "s3" {
  source       = "../../modules/s3"
  project      = var.project
  environment  = var.environment
  notificacion = false
  encrypt      = false
}
