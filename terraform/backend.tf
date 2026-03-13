terraform {
  backend "s3" {
    bucket         = "banking-terraform-state-rajashekar"
    key            = "dev/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-lock"
    encrypt        = true
  }
}