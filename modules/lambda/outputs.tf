output "arn_lambda" {
  value = aws_lambda_function.processor.arn
}

output "id_lambda" {
  value = aws_lambda_function.processor.id
}

output "name_lambda" {
  value = aws_lambda_function.processor.function_name
}