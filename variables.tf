variable "name" {
  type        = string
  description = "The name of the node."
}

variable "subnet_id" {
  type        = string
  description = "VPC Subnet ID to launch in."
}

variable "bucket_name_access" {
  type        = string
  description = "(Optional) Bucket name the node needs access to."
  default     = null
}

variable "aws_route53_zone" {
  type        = string
  description = "A route53 zone to create a dns entry for the node"
  default     = null
}

variable "technical_account_ssh" {
  type        = string
  description = "(Optional) SSH Key name."
  default     = "eg-test"
}

variable "data_snapshot_id" {
  type        = string
  description = "(Optional) Data volume snapshot-id to use during creation."
  default     = ""
}

variable "data_volume_size" {
  type        = number
  description = "(Optional) Size of data volume in GB."
  default     = 40
}

variable "data_volume_type" {
  type        = string
  description = "(Optional) root volume type (standard, gp2, gp3, io1, io2, sc1, st1)"
  default     = "gp2"
}

variable "root_volume_size" {
  type        = string
  description = "(Optional) Size of root volume in GB."
  default     = "30"
}

variable "root_volume_type" {
  type        = string
  description = "(Optional) root volume type (standard, gp2, gp3, io1, io2, sc1, st1)"
  default     = "gp2"
}

variable "instance_type" {
  type        = string
  description = "(Optional) EC2 Instance type."
  default     = "t3a.medium"
}

variable "security_group_id" {
  type        = string
  description = "ID of security group attached to the instance."
}

variable "ebs_optimized" {
  type        = bool
  default     = false
  description = "(Optional) whether to ebs optimize or not."
}

variable "ami_image_id" {
  type        = string
  description = "AWS AMI image ID"
}
