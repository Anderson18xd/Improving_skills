output "rds_endpoint" {
  value = aws_db_instance.db.endpoint
}

output "sg_rds" {
  value = aws_security_group.sg_rds.id
}