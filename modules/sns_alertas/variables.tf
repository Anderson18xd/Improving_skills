variable "project" {
  type = string
}

variable "environment" {
  type = string
}

variable "arn_kms" {
  default = ""
  type    = string
}

variable "email" {
  default = ""
  type    = string
}