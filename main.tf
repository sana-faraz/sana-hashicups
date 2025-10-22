provider "aws" {
  region = var.aws_region
}

module "test1" {
  source         = "./modules"
  project_name   = var.project_name
  s3_bucket_name = var.s3_bucket_name
  instance_type  = var.instance_type
  length         = var.ramdom_id_length
}