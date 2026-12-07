module "s3" {
  source            = "../../modules/s3"
  project           = var.project
  environment       = var.environment
  notificacion      = true
  aws_sqs_queue_arn = module.aws_sqs_queue.aws_sqs_queue_arn
  encrypt           = true
  arn_kms           = module.kms.arn_kms
  depends_on = [module.aws_sqs_queue]
}
