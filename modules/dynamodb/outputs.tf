output "arn_dynamodb" {
  value = aws_dynamodb_table.dynamodb.arn
}

output "id_dynamodb" {
  value = aws_dynamodb_table.dynamodb.id
}
