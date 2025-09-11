resource "aws_instance" "web" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [var.security_group_id]

  tags = { Name = var.name }

  # Install Docker, enable it, and add ubuntu user to docker group
  user_data = <<-EOF
              #!/bin/bash
              set -e
              apt-get update -y

              apt-get install -y awscli
              apt-get install -y docker.io
              systemctl enable docker
              systemctl start docker

              usermod -aG docker ubuntu
              echo 'Ready for docker load/run.'
              EOF
}