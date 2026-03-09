data "aws_ami" "latest" {
  owners      = ["amazon"]
  most_recent = true

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

module "ec2" {
  source        = "./modules/ec2_instance"
  ami_id        = data.aws_ami.latest.id
  instance_type = var.instance_type
  key_name      = var.key_name
  tags          = var.tags
  project_name  = var.project_name
  environment   = var.environment
}

module "ebs" {
  source            = "./modules/ebs_volume"
  availability_zone = module.ec2.availability_zone
  size              = var.ebs_volume_size
  type              = var.ebs_volume_type
  kms_key_id        = var.kms_key_id
  instance_id       = module.ec2.instance_id
  tags              = var.tags
  project_name      = var.project_name
  environment       = var.environment
}
