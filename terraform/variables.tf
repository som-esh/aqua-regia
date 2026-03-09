variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "prod"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "random-term-app"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "key_name" {
  description = "Key pair"
  type        = string
}

variable "ebs_volume_size" {
  description = "Size of EBS"
  type        = number
  default     = 50
}

variable "ebs_volume_type" {
  description = "EBS volume"
  type        = string
  default     = "gp3"
}

variable "kms_key_id" {
  description = "KMS key ID"
  type        = string
  default     = ""
}

variable "tags" {
  description = "Map of tags"
  type        = map(string)
  default     = {}
}
