resource "aws_ebs_volume" "this" {
  availability_zone = var.availability_zone
  size              = var.size
  type              = var.type
  encrypted         = true

  # if kms_key_id is empty, AWS will default to the AWS managed key for EBS
  kms_key_id = var.kms_key_id != "" ? var.kms_key_id : null

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-volume"
  })
}

resource "aws_volume_attachment" "this" {
  device_name = var.device_name
  volume_id   = aws_ebs_volume.this.id
  instance_id = var.instance_id
}

output "volume_id" {
  value = aws_ebs_volume.this.id
}
