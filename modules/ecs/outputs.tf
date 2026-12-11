output "nombre_ecs" {
  value = aws_ecs_cluster.ecs.name
}

output "cluster_ecs" {
  value = aws_ecs_cluster.ecs.id
}