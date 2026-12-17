#trivy:ignore:AVD-AWS-0095
resource "aws_sns_topic" "sns_alertas" {
  name              = "sns-file-processed-${var.project}-${var.environment}"
  kms_master_key_id = var.arn_kms
  tags = {
    Name        = "sns-file-processed-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

resource "aws_sns_topic_subscription" "sub" {
  topic_arn = aws_sns_topic.sns_alertas.arn
  protocol  = "email"
  endpoint  = var.email
}