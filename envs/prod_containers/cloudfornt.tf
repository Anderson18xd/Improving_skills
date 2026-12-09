module "cloudfront" {
  source             = "../../modules/cloudfront"
  project            = var.project
  environment        = var.environment
  bucket_arn         = module.s3.arn_s3
  bucket_domain_name = module.s3.dominio_s3
  bucket_bucket      = module.s3.bucket_s3
  bucket_id          = module.s3.id_s3

}
