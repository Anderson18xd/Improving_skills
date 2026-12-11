output "valor_secreto" {
  value     = data.aws_secretsmanager_secret_version.version_actual.secret_string
  sensitive = true
}

output "ssm_value" {
  value = aws_ssm_parameter.secret.value
}

output "arn_ssm" {
  value = aws_ssm_parameter.secret.arn
}

output "arn_sec_man" {
  value = aws_secretsmanager_secret.secret.arn
}
