variable "ami_id" {
  description = "AMI ID supplied when deploying the example"
  type        = string
}

resource "aws_security_group" "insecure_sg" {
  name        = "secure-security-group"
  description = "Security group with restricted SSH access"

  ingress {
    description = "Allow SSH only from the trusted network"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.1.0/24"]
  }
}

resource "aws_iam_role" "example_role" {
  name = "example-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_instance_profile" "example_profile" {
  name = "example-ec2-profile"
  role = aws_iam_role.example_role.name
}

resource "aws_instance" "example" {
  ami                  = var.ami_id
  instance_type        = "t2.micro"
  ebs_optimized        = true
  monitoring           = true
  iam_instance_profile = aws_iam_instance_profile.example_profile.name

  vpc_security_group_ids = [
    aws_security_group.insecure_sg.id
  ]

  root_block_device {
    encrypted = true
  }

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }
}