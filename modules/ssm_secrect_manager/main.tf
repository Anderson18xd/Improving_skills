resource "aws_ssm_parameter" "secret" {
  name        = "/${var.project}/${var.environment}"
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
  name                    = "password-${var.project}-${var.environment}"
  recovery_window_in_days = 0
  tags = {
    Name        = "secretmanager-password-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

resource "aws_secretsmanager_secret_version" "value" {
  secret_id     = aws_secretsmanager_secret.secret.id
  secret_string = var.db_password
}
