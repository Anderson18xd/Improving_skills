module "lambda" {
  source        = "../../modules/lambda"
  project       = var.project
  environment   = var.environment
  arn_s3        = module.s3.arn_s3
  dynamodb_arn  = module.dynamodb.arn_dynamodb
  sns_topic_arn = module.sns.arn_sns
  sqs_queue_arn = module.aws_sqs_queue.aws_sqs_queue_arn
  dynamodb_name = module.dynamodb.name_dynamodb
  arn_kms       = module.kms.arn_kms
}