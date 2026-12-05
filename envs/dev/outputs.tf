output "vpc_id" {
  value = module.vpc.vpc_id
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

output "id_ec2" {
  value = module.ec2.id_ec2
}

output "arn_ec2" {
  value = module.ec2.arn_ec2
}

output "sg-ec2" {
  value = module.ec2.sg-ec2
}

output "ip_ec2" {
  value = module.ec2.ip_ec2
}

output "rds_endpoint" {
  value = module.rds.rds_endpoint
}

output "sg_rds" {
  value = module.rds.sg_rds
}