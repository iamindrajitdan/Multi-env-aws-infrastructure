# Get default VPC
data "aws_vpc" "default" {
  default = true
}

# Security group allowing SSH access
resource "aws_security_group" "main" {
  name        = "${var.env}-allow-ssh"
  description = "Allow SSH inbound traffic"
  vpc_id      = data.aws_vpc.default.id

  # SSH access from anywhere (consider restricting in production)
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow all outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.env}-security-group"
    Environment = var.env
  }
}

# EC2 instances with count-based naming
resource "aws_instance" "main" {
  count                  = var.instance_count
  ami                    = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.main.id]

  tags = {
    Name        = "${var.env}-instance-${count.index + 1}"
    Environment = var.env
  }
}
