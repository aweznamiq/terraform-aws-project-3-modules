variable "vpc_id" {
  type = string
}

variable "public_subnet_a_id" {
  type = string
}

variable "public_subnet_b_id" {
  type = string
}

variable "alb_security_group_id" {
  type = string
}

variable "target_instance_id" {
  type = string
}

variable "project_name" {
  type = string
}

variable "target_port" {
  type    = number
  default = 80
}