output "aws_sqs_queue_arn" {
  value = aws_sqs_queue.queue.arn
}

output "url_sqs" {
  value = aws_sqs_queue.queue.url
}

output "url_dlq" {
  value = aws_sqs_queue.queue_deadletter.url
}

