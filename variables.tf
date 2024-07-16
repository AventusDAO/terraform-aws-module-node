variable "name" {
  type        = string
  description = "Name to use when creating resources."
}

variable "kms_key_id" {
  type        = string
  default     = null
  description = "KMS key ID to use for encryption EBS volume/S3. Defaults to null, meaning the default key is used."
}

variable "environment" {
  type        = string
  description = "Environment to use when creating resources"
}
variable "ec2_settings" {
  type = object({
    ami                    = optional(string, null)
    instance_type          = optional(string, "t3a.medium")
    key_name               = optional(string, null)
    monitoring             = optional(bool, true)
    subnet_id              = string
    ebs_optimized          = optional(bool, false)
    vpc_security_group_ids = list(string)

    root_block_device = optional(object({
      volume_size = optional(number, 30)
      volume_type = optional(string, "gp3")
      encrypted   = optional(bool, true)
    }))
  })

  default = {
    ami                    = null
    instance_type          = "t3a.medium"
    key_name               = null
    monitoring             = true
    subnet_id              = null
    ebs_optimized          = false
    vpc_security_group_ids = null

    root_block_device = {
      volume_size = 30
      volume_type = "gp3"
      encrypted   = true
    }
  }

  description = <<-_EOT
  {
    ami : "Amazon Machine Image (AMI) ID to use for the EC2 instance. Defaults to null, meaning the AMI must be specified."
    instance_type = Instance type for the EC2 instance. Defaults to 't3a.medium'.
    key_name = Key pair name to use for the EC2 instance. Defaults to null, meaning no key pair is used.
    monitoring = Indicates whether detailed monitoring is enabled for the EC2 instance. Defaults to true.
    subnet_id = Subnet ID in which to launch the EC2 instance.
    ebs_optimized = Indicates whether the instance is optimized for Amazon EBS I/O. Defaults to false.
    vpc_security_group_ids = List of VPC security group IDs to associate with the EC2 instance.
    root_block_device = {
      volume_size = Size of the root EBS volume in GiB. Defaults to 30.
      volume_type = Type of the root EBS volume. Defaults to 'gp3'.
      encrypted   = Indicates whether the root EBS volume is encrypted. Defaults to true.
    }
  }
  _EOT
}

variable "ec2_data_volume_settings" {
  type = object({
    size        = optional(number, 50)
    type        = optional(string, "gp3")
    encrypted   = optional(bool, true)
    snapshot_id = optional(string, null)
  })

  default = {
    size        = 50
    type        = "gp3"
    encrypted   = true
    snapshot_id = null
  }

  description = <<-_EOT
  {
      size = Size of the root EBS volume in GiB. Defaults to 30G.
      type = Type of the root EBS volume. Defaults to 'gp3'.
      encrypted   = Indicates whether the root EBS volume is encrypted. Defaults to true.
      snapshot_id = (Optional) A snapshot to base the EBS volume off of.
  }
  _EOT
}

variable "s3_settings" {
  type = object({
    create_bucket           = optional(bool, false)
    use_existing_bucket     = optional(bool, false)
    existing_s3_bucket_name = optional(string, null)
  })

  default = {
    create_bucket           = false
    use_existing_bucket     = false
    existing_s3_bucket_name = null
  }

  description = <<-_EOT
  {
      create_bucket = Create new S3 bucket for node. Default to false.
      use_existing_bucket = Use existing S3 bucket for node. Default to false.
      existing_s3_bucket_name = S3 bucket name to use when `use_existing_bucket = true`. Default to null
  }
  _EOT
}
variable "tags" {
  description = "(Optional) A mapping of tags to assign to the bucket."
  type        = map(string)
  default     = {}
}
