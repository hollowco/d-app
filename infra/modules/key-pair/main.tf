resource "aws_key_pair" "dev_keys" {
  key_name   = var.name
  public_key = file(var.public_key_path)
}