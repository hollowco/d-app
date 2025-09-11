module "security_group" {
  source = "../../modules/security-group"
  name   = "d-app"
  my_ip  = var.my_ip
}

module "key_pair" {
  source          = "../../modules/key-pair"
  name            = "dev-key"
  public_key_path = var.public_key_path
}

module "ec2" {
  source            = "../../modules/ec2-instance"
  ami_id            = data.aws_ami.ubuntu.id
  instance_type     = "t2.micro"
  key_name          = module.key_pair.name
  security_group_id = module.security_group.id
  name              = "d-app-dev-instance"
}


module "ecr" {
  source = "../../modules/ecr-repo"
  name   = "docker-images"
}
