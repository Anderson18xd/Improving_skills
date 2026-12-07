module "aws_sqs_queue" {
  source         = "../../modules/sqs_queue"
  project        = var.project
  environment    = var.environment
  s3_arn         = module.s3.arn_s3
  lambda_timeout = 30
}
