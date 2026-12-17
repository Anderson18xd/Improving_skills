output "id_ec2" {
  value = aws_instance.ec2.id
}

output "ip_ec2" {
  value = aws_instance.ec2.public_ip
}

output "arn_ec2" {
  value = aws_instance.ec2.arn
}

output "sg-ec2" {
  value = aws_security_group.sg_ec2.id
}

output "ip-ec2" {
  value = aws_instance.ec2.private_ip
}