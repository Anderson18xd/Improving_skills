variable "project" {
  type    = string
}

variable "environment" {
  type    = string
}

variable "notificacion" {
  type    = bool
}

variable "aws_sqs_queue_arn" {
  default = ""
  type    = string
}
