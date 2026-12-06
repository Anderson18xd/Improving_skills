output "arn_alb" {
  value = aws_autoscaling_group.asg.arn
}

output "id_asg" {
  value = aws_autoscaling_group.asg.id
}

output "id_lt" {
  value = aws_launch_template.lt.id
}