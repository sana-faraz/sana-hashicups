variable "s3_bucket_name" {
  type        = string
  description = "S3 bucket name for logs/artifacts. Must be globally unique."
  # set via terraform.tfvars or HCP variable
}

variable "project_name" {
  type    = string
  default = "sana_hashicups"
  # set via terraform.tfvars or HCP variable
}

variable "enable_cloudwatch" {
  type    = bool
  default = true
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "ami" {
  type    = list(string)
  default = ["ami-0b967c22fe917319b"]
}

variable "aws_region" {
  description = "AWS region to deploy the EC2 instance"
  type        = string
  default     = "us-west-1"
}

variable "allowed_ports" {
  type    = list(number)
  default = [22, 80, 443]
}

variable "tags" {
  type = map(string)
  default = {
    Environment = "dev"
    Owner       = "Sana"
  }
}

variable "length" {
  type    = number
  default = 4
}

