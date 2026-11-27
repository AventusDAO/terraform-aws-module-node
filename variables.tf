variable "name" {
  type        = string
  description = "Name to use when creating resources."
}

variable "cloudwatch_log_group" {
  type        = string
  description = "Cloudwatch log group to use when creating log streams"
  default     = null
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
    instance_type          = optional(string, "c5a.xlarge")
    key_name               = optional(string, null)
    monitoring             = optional(bool, true)
    subnet_id              = string
    ebs_optimized          = optional(bool, false)
    vpc_security_group_ids = list(string)
    root_block_device = optional(
      object({
        volume_size = optional(number)
        volume_type = optional(string)
        encrypted   = optional(bool)
        }
      ),
      {
        volume_size = 30
        volume_type = "gp3"
        encrypted   = true
      }
    )
  })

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
    create      = optional(bool, true)
  })

  default = {
    size        = 50
    type        = "gp3"
    encrypted   = true
    snapshot_id = null
    create      = true
  }

  description = <<-_EOT
  {
      size = Size of the root EBS volume in GiB. Defaults to 30G.
      type = Type of the root EBS volume. Defaults to 'gp3'.
      encrypted   = Indicates whether the root EBS volume is encrypted. Defaults to true.
      snapshot_id = (Optional) A snapshot to base the EBS volume off of.
      create      = (Optional) Set to false to detach and DELETE this volume, once the node runs from ec2_data_volume_replacement. Defaults to true.
  }
  _EOT
}

variable "ec2_data_volume_replacement" {
  type = object({
    enable      = optional(bool, false)
    size        = optional(number, 50)
    device_name = optional(string, "/dev/sdg")
  })

  default = {}

  description = <<-_EOT
  {
      enable      = Create a second, empty data volume and attach it to the instance. Used to move a node to a smaller volume, see main.tf. Defaults to false.
      size        = Size of the replacement EBS volume in GiB. Defaults to 50.
      device_name = Device name of the attachment. Defaults to '/dev/sdg'.
  }
  It takes its type, encryption and tags from ec2_data_volume_settings and volume_tags.
  _EOT
}

variable "ec2_data_volume_dlm" {
  type = object({
    enable        = optional(bool, false)
    interval      = optional(number, 24)
    interval_unit = optional(string, "HOURS")
    times         = optional(list(string), ["00:00"])
    retain_rule   = optional(number, 14)
  })

  default = {
    enable        = false
    interval      = 24
    interval_unit = "HOURS"
    times         = ["00:00"]
    retain_rule   = 14
  }

  description = <<-_EOT
  {
      enable        = Create resources for DLM data volume backup
      interval      = (Optional) How often this lifecycle policy should be evaluated. 1, 2,3,4,6,8,12 or 24 are valid values. Conflicts with cron_expression. If set, interval_unit and times must also be set.
      interval_unit = (Optional) The unit for how often the lifecycle policy should be evaluated. HOURS is currently the only allowed value and also the default value. Conflicts with cron_expression. Must be set if interval is set.
      times         = (Optional) A list of times in 24 hour clock format that sets when the lifecycle policy should be evaluated. Max of 1. Conflicts with cron_expression. Must be set if interval is set.
      retain_rule   = (Required) See the retain_rule block. Max of 1 per schedule.
  }
  _EOT
}

variable "s3_settings" {
  type = object({
    create_bucket = optional(bool, false)
    bucket_name   = optional(string, null)
  })

  default = {
    create_bucket = false
    bucket_name   = null
  }

  description = <<-_EOT
  {
      create_bucket = Create new S3 bucket for node. Default to false.
      bucket_name   = Custom name for S3 bucket. If null, will use auto-generated name based on name-node-environment format.
  }
  _EOT
}
variable "tags" {
  description = "(Optional) A mapping of tags to assign to all resources."
  type        = map(string)
  default     = {}
}

variable "volume_tags" {
  description = "(Optional) A mapping of tags to assign to EBS volumes."
  type        = map(string)
  default     = {}
}
