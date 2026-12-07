resource "aws_s3_bucket" "s3" {
  bucket = "my-bucket-${var.project}-${var.environment}-2026-12"
  
  tags = {
    Name        = "s3-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "encrypt" {
  count = var.encrypt ? 1 : 0
  bucket = aws_s3_bucket.s3.id

  rule {
    apply_server_side_encryption_by_default {
      kms_master_key_id = var.arn_kms
      sse_algorithm     = "aws:kms"
    }
  }
}


resource "aws_s3_bucket_public_access_block" "this" {
  bucket = aws_s3_bucket.s3.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}


resource "aws_s3_bucket_notification" "bucket_notification" {
  count  = var.notificacion ? 1 : 0
  bucket = aws_s3_bucket.s3.id

  queue {
    queue_arn = var.aws_sqs_queue_arn
    events    = ["s3:ObjectCreated:*"]
  }
}
