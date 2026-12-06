variable "project" {
  type = string
}

variable "environment" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "sg-ec2" {
  type = string
}
variable "name_subnet" {
  type = list(string)
}

variable "multi_az" {
  type = bool
}