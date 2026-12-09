output "domain_name" {
  value = module.cloudfront.domain_name
}

output "dns_name_alb" {
  value = module.alb.dns_alb
}

output "url_ecr" {
  value = module.ecr.url_ecr
}

output "ecs_name" {
  value = module.ecs.cluster_ecs
}
