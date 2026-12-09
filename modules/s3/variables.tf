variable "project" {
  type = string
}

variable "environment" {
  type = string
}

variable "notificacion" {
  default = false
  type = bool
}

variable "aws_sqs_queue_arn" {
  default = ""
  type    = string
}

variable "encrypt" {
  default = false
  type = bool
}

variable "arn_kms" {
  default = ""
  type = string
}