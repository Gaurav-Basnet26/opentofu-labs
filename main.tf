resource "aws_instance" "ubuntu_server" {

  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
  key_name      = var.key_name

  tags = merge(
    local.common_tags,
    {
      Name = "${local.project_name}-${local.environment}-server"
    }
  )
}
