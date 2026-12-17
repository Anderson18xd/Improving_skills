output "arn_sns" {
  value = aws_sns_topic.sns_alertas.arn
}

output "id_sns" {
  value = aws_sns_topic.sns_alertas.id
}