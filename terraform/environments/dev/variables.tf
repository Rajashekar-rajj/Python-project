variable "region" {}
variable "vpc_cidr" {}
variable "my_ip" {}
variable "db_name" {}
variable "db_user" {}
variable "db_password" {
  sensitive = true
}