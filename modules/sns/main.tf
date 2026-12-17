resource "aws_sns_topic" "sns" {
  name              = "sns-file-processed-${var.project}-${var.environment}"
  kms_master_key_id = var.arn_kms
  tags = {
    Name        = "sns-file-processed-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}