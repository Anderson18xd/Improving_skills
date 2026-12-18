resource "aws_budgets_budget" "control" {
  name         = "budget-monthly"
  budget_type  = "COST"
  limit_amount = "10"
  limit_unit   = "USD"
  time_unit    = "MONTHLY"


  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 80
    threshold_type             = "PERCENTAGE"
    notification_type          = "ACTUAL"
    subscriber_email_addresses = [var.email]
  }

  tags = {
    Name        = "budget-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}
