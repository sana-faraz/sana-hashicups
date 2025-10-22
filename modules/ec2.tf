resource "aws_security_group" "sana_hashicups_sg" {

  dynamic "ingress" {
    for_each = var.allowed_ports
    content {
      from_port   = ingress.value
      to_port     = ingress.value
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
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
  ami                    = var.ami[0]
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.sana_hashicups_sg.id]
  iam_instance_profile   = aws_iam_instance_profile.ec2_profile.name
  user_data              = file("${path.module}/userdata.sh")
  tags                   = merge(var.tags, { Name = "sana-hashicups-server" }) # Merge values for maps
}

output "public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.sana_hashicups.public_ip
}

output "instance_url" {
  description = "Public URL of the running HashiCups API"
  value       = "http://${aws_instance.sana_hashicups.public_dns}"
}

