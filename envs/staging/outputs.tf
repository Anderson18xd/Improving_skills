output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnets_id" {
  value = module.vpc.public_subnets
}

output "private_subnets_id" {
  value = module.vpc.private_subnets
}

output "dns_alb" {
  value = module.alb.dns_alb
}

output "rds_endpoint" {
  value = module.rds.rds_endpoint
}

output "name_s3" {
  value = module.s3.name_s3
}