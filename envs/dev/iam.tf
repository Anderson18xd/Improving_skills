module "iam" {
  source      = "../../modules/iam"
  project     = var.project
  environment = var.environment
  arn_s3      = module.s3.arn_s3
}