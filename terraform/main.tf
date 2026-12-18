resource "aws_security_group" "insecure_sg" {
  name        = "insecure-security-group"
  description = "Intentionally insecure security group for testing"

  ingress {
    description = "Allow SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}