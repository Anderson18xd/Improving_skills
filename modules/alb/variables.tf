variable "project" {
  type = string
}

variable "environment" {
  type = string
}


variable "subnet_ids" {
  type = list(string)
}

variable "ec2_instances" {
  type = set(string)
}

variable "vpc_id" {
  type = string
}

variable "is_ecr" {
  type = bool
}
