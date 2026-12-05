output "vpc_id" {
  value = module.vpc.private-subnet_id
}

output "public-subnet_id" {
  value = module.vpc.public-subnet_id
}

output "private-subnet_id" {
  value = module.vpc.private-subnet_id
}

output "arn_s3" {
  value = module.s3.arn_s3
}

output "name_s3" {
  value = module.s3.name_s3
}

output "name_instance_profile" {
  value = module.iam.name_instance_profile
}