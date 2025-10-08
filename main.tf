provider "aws" {
  region     = var.aws_region
  access_key = "ASIAXRUDEVLC3MR2ZGCK"
  secret_key = "h37Bl0AydqVeqcIiH8yif7yDYe5tkVgP5DI+m6Ux"
}

# Security group to allow HTTP
resource "aws_security_group" "sana_hashicups_sg" {
  name_prefix = "sana_hashicups-"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# EC2 instance
resource "aws_instance" "sana_hashicups" {
  ami                    = "ami-0b967c22fe917319b" 
  instance_type           = var.instance_type
  vpc_security_group_ids  = [aws_security_group.sana_hashicups_sg.id]
  user_data               = file("${path.module}/userdata.sh")

  tags = {
    Name = "sana-hashicups-server"
  }
}