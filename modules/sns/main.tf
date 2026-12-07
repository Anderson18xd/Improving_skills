resource "aws_sns_topic" "sns" {
  name = "sns-file-processed-${var.project}-${var.environment}"

  tags = {
    Name        = "sns-file-processed-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}