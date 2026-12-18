output "arn_cloudwatch_cpu" {
  value = aws_cloudwatch_metric_alarm.cpu.arn
}

output "arn_cloudwatch_http" {
  value = aws_cloudwatch_metric_alarm.http.arn
}