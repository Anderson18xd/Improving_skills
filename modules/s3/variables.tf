variable "project" {
  type = string
}

variable "environment" {
  type = string
}

variable "notificacion" {
  default = false
  type    = bool
}

variable "aws_sqs_queue_arn" {
  default = ""
  type    = string
}

variable "arn_kms" {
  default = "AES256"
  type    = string
}