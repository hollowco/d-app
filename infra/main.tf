provider "aws" {
  region = var.aws_region
}

data "aws_ami" "ubuntu_2404" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_key_pair" "dev_keys" {
  key_name   = "d-app-dev-key"
  public_key = file(var.public_key_path)
}

resource "aws_security_group" "web" {
  name = "d-app"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_ip]
  }

  ingress {
    description = "HTTP"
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

resource "aws_instance" "web" {
  ami                    = data.aws_ami.ubuntu_2404.id
  instance_type          = "t2.micro"
  key_name               = aws_key_pair.dev_keys.key_name
  vpc_security_group_ids = [aws_security_group.web.id]

  tags = { Name = "d-app-free-tier" }

  # Install Docker, enable it, and add ubuntu user to docker group
  user_data = <<-EOF
              #!/bin/bash
              set -e
              apt-get update -y

              apt-get install -y docker.io
              systemctl enable docker
              systemctl start docker

              usermod -aG docker ubuntu
              echo 'Ready for docker load/run.'
              EOF
}

output "public_ip" {
  value = aws_instance.web.public_ip
}