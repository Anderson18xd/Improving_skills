variable "project" {
  type = string
}

variable "environment" {
  type = string
}

variable "url_ecr" {
  type = string
}

variable "secretmanager_secret" {
  type = string
}

variable "ssm_value" {
  type = string
}

variable "arn_ssm" {
  type = string
}

variable "arn_sec_man" {
  type = string
}

variable "arn_target_group" {
  type = string
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "alb_listener_arn" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "sg_alb" {
  type = string
}

variable "aws_region" {
  type = string
}