variable "project" {
  type = string
}

variable "environment" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "instance_profile" {
  default = ""
  type    = string
}

variable "vpc_id" {
  type = string
}

variable "with_cloudfront" {
  type = bool
}