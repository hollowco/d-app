variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-central-1"
}

variable "public_key_path" {
  description = "Path to SSH public key"
  type        = string
  default     = "~/.ssh/github-action-deploy.pub"
  sensitive   = true
}

variable "my_ip" {
  description = "Your public IP/CIDR to allow SSH (e.g., 1.2.3.4/32)"
  type        = string
  sensitive   = true
}
