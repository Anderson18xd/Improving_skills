output "arn_alb" {
  value = aws_lb.alb.arn
}

output "id_alb" {
  value = aws_lb.alb.id
}

output "dns_alb" {
  value = aws_lb.alb.dns_name
}