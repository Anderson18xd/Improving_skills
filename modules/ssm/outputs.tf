output "secretmanager_name" {
  value = aws_secretsmanager_secret.secret.name
}

output "ssm_name" {
  value = aws_ssm_parameter.secret.name
}


