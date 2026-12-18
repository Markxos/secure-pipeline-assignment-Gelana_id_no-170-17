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

resource "aws_instance" "example" {
  ami           = var.ami_id
  instance_type = "t2.micro"

  vpc_security_group_ids = [
    aws_security_group.insecure_sg.id
  ]

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }
}