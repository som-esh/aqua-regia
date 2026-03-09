output "instance_id" {
  description = "ID of EC2 instance"
  value       = module.ec2.instance_id
}

output "instance_public_ip" {
  description = "Public IP of EC2 instance"
  value       = module.ec2.public_ip
}

output "ebs_volume_id" {
  description = "ID of EBS volume"
  value       = module.ebs.volume_id
}
