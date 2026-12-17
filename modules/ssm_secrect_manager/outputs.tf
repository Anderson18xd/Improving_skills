output "arn_ssm" {
  value = aws_ssm_parameter.secret.arn
}

output "arn_sec_man" {
  value = aws_secretsmanager_secret.secret.arn
}
