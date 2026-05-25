variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "project_name" {
  type    = string
  default = "prod"
}

variable "instance_type" {
  type    = string
  default = "t2.micro"
}
variable "db_username" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}