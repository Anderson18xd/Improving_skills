output "name_ecs" {
  value = aws_ecs_cluster.ecs.name
}

output "cluster_ecs" {
  value = aws_ecs_cluster.ecs.id
}

output "name_cluster" {
  value = aws_ecs_cluster.ecs.name
}

output "name_service" {
  value = aws_ecs_service.ecs.name
}