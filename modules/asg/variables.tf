variable "project" {
  type = string
}

variable "environment" {
  type = string
}

variable "vpc_id" {
  type = string 
}

variable "sg_alb" {
  type = string
}

variable "iam_instance_profile" {
  type = string
}

variable "target_group_arns" {
  type = list(string)
}

variable "private_subnets" {
  type = list(string)
}