output "arn_alb" {
  value = aws_autoscaling_group.asg.arn
}

output "id_asg" {
  value = aws_autoscaling_group.asg.id
}

output "id_lt" {
  value = aws_launch_template.lt.id
}

output "sg_ec2" {
  value = aws_security_group.ec2_sg.id
}