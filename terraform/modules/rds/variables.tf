variable "private_subnet_ids" {}
variable "rds_sg_id" {}
variable "db_name" {}
variable "db_user" {}
variable "db_password" {
  sensitive = true
}