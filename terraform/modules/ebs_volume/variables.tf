variable "availability_zone" {
  description = "AZ in which to create the volume"
  type        = string
}

variable "size" {
  description = "Size of the volume in GB"
  type        = number
}

variable "type" {
  description = "EBS volume type (gp2, gp3, etc)"
  type        = string
}

variable "kms_key_id" {
  description = "KMS key ID used to encrypt the volume (empty for default)"
  type        = string
  default     = ""
}

variable "device_name" {
  description = "Device name to attach the volume as"
  type        = string
  default     = "/dev/sdh"
}

variable "instance_id" {
  description = "ID of the instance to attach to"
  type        = string
}

variable "tags" {
  description = "Tags to apply to the volume"
  type        = map(string)
  default     = {}
}

variable "project_name" {
  description = "Project name for naming resources"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}
