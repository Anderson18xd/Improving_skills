output "arn_s3" {
  value = aws_s3_bucket.s3.arn
}

output "name_s3" {
  value = aws_s3_bucket.s3.bucket
}
