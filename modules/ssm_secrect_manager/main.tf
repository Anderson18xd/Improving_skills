resource "aws_ssm_parameter" "secret" {
  name        = "/app/prod/env"
  description = "Configuracion de la app"
  type        = "String"
  value       = var.conf_app_variable

  tags = {
    Name        = "ssm-conf-app-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

resource "aws_secretsmanager_secret" "secret" {
  name = "password-${var.project}-${var.environment}"
  tags = {
    Name        = "secretmanager-password-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

data "aws_secretsmanager_secret_version" "version_actual" {
  secret_id = aws_secretsmanager_secret.secret.id
}

