output "arn_s3" {
  value = aws_s3_bucket.s3.arn
}

output "name_s3" {
  value = aws_s3_bucket.s3.bucket
}

output "dominio_s3" {
  value = aws_s3_bucket.s3.bucket_regional_domain_name
}

output "bucket_s3" {
  value = aws_s3_bucket.s3.bucket
}

output "id_s3" {
  value = aws_s3_bucket.s3.id
}