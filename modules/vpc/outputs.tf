output "vpc_id" {
  value = aws_vpc.main.id
}

output "public-subnet_id" {
  value = { for k, v in aws_subnet.public : k => v.id }
}

output "private-subnet_id" {
  value = { for k, v in aws_subnet.private : k => v.id }
}
