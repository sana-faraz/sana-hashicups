variable "aws_region" {
  description = "AWS region to deploy the EC2 instance"
  type        = string
  default     = "us-west-1"
}

variable "project_name" {
  default = "sana-demo"
}

variable "s3_bucket_name" {
  default = "hashicups-bucket"
}

variable "ramdom_id_length" {
  default = 4
}

variable "instance_type" {
  default = "t2.micro"
}
