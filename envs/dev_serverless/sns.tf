module "sns" {
  source      = "../../modules/sns"
  project     = var.project
  environment = var.environment
  arn_kms     = module.kms.arn_kms
}