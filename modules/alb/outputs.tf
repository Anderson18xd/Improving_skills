output "arn_alb" {
  value = aws_lb.alb.arn
}

output "id_alb" {
  value = aws_lb.alb.id
}

output "dns_alb" {
  value = aws_lb.alb.dns_name
}

output "sg_alb" {
  value = aws_security_group.alb_sg.id
}

output "target_group_arns" {
  value = aws_lb_target_group.target_group.arn
}