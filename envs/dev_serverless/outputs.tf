output "s3_name" {
  value = module.s3.name_s3
}

output "url_sqs" {
  value = module.aws_sqs_queue.url_sqs
}

output "url_dlq" {
  value = module.aws_sqs_queue.url_dlq
}

output "name_dynamodb" {
  value = module.dynamodb.name_dynamodb
}

output "arn_sns" {
  value = module.sns.arn_sns
}

output "function_name_lambda" {
  value = module.lambda.name_lambda
}

