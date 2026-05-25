variable "subnet_id" {
  type = string
}

variable "security_group_id" {
  type = string
}

variable "iam_instance_profile" {
  type = string
}

variable "project_name" {
  type = string
}

variable "instance_type" {
  type = string
  default = "t3.micro"
}