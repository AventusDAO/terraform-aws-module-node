module "role_ec2" {
  source  = "cloudposse/iam-role/aws"
  version = "0.22.0"

  name                     = local.ec2_instance_profile_name
  instance_profile_enabled = true
  policy_description       = "Access for ec2 chain node"
  role_description         = "EC2 IAM role used by chain node"

  principals = {
    Service = ["ec2.amazonaws.com"]
  }

  policy_document_count = var.s3_settings.create_bucket ? 1 : 0
  policy_documents = [
    data.aws_iam_policy_document.additional_node_access.json,
  ]

  managed_policy_arns = [
    "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy",
    "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore",
    "arn:aws:iam::aws:policy/AmazonSSMManagedEC2InstanceDefaultPolicy"
  ]
}

resource "aws_instance" "this" {
  ami                    = local.ami
  instance_type          = var.ec2_settings.instance_type
  key_name               = var.ec2_settings.key_name
  monitoring             = var.ec2_settings.monitoring
  subnet_id              = var.ec2_settings.subnet_id
  ebs_optimized          = var.ec2_settings.ebs_optimized
  vpc_security_group_ids = var.ec2_settings.vpc_security_group_ids
  iam_instance_profile   = module.role_ec2.instance_profile

  root_block_device {
    volume_size = var.ec2_settings.root_block_device.volume_size
    volume_type = var.ec2_settings.root_block_device.volume_type
    encrypted   = var.ec2_settings.root_block_device.encrypted
    kms_key_id  = var.kms_key_id
  }

  lifecycle {
    ignore_changes = [ami]
  }

  tags = var.tags
}

resource "aws_ebs_volume" "this" {
  count = var.ec2_data_volume_settings.create ? 1 : 0

  availability_zone = data.aws_subnet.this.availability_zone
  size              = var.ec2_data_volume_settings.size
  type              = var.ec2_data_volume_settings.type
  encrypted         = var.ec2_data_volume_settings.encrypted
  snapshot_id       = var.ec2_data_volume_settings.snapshot_id
  kms_key_id        = var.ec2_data_volume_settings.encrypted ? var.kms_key_id : null

  tags = merge(
    var.tags,
    var.volume_tags,
  )
}

resource "aws_volume_attachment" "this" {
  count = var.ec2_data_volume_settings.create ? 1 : 0

  device_name = "/dev/sdf"
  volume_id   = aws_ebs_volume.this[0].id
  instance_id = aws_instance.this.id
}

# The two resources above had no count before ec2_data_volume_settings.create was added.
moved {
  from = aws_ebs_volume.this
  to   = aws_ebs_volume.this[0]
}

moved {
  from = aws_volume_attachment.this
  to   = aws_volume_attachment.this[0]
}

# Replacement data volume. An EBS volume cannot be shrunk, and changing size downwards or
# snapshot_id on the volume above destroys it. To move a node to a smaller volume:
#   1. set ec2_data_volume_replacement.enable = true: an empty volume is created and attached
#      next to the original one;
#   2. on the host, create a file system on it, copy the data and mount it in place of the
#      original (mount by UUID: the kernel device name does not follow device_name);
#   3. set ec2_data_volume_settings.create = false: the original volume is detached and deleted.
# It takes the type, encryption and tags of the original, so a DLM policy that targets
# volume_tags backs it up too.
resource "aws_ebs_volume" "replacement" {
  count = var.ec2_data_volume_replacement.enable ? 1 : 0

  availability_zone = data.aws_subnet.this.availability_zone
  size              = var.ec2_data_volume_replacement.size
  type              = var.ec2_data_volume_settings.type
  encrypted         = var.ec2_data_volume_settings.encrypted
  kms_key_id        = var.ec2_data_volume_settings.encrypted ? var.kms_key_id : null

  tags = merge(
    var.tags,
    var.volume_tags,
  )
}

resource "aws_volume_attachment" "replacement" {
  count = var.ec2_data_volume_replacement.enable ? 1 : 0

  device_name = var.ec2_data_volume_replacement.device_name
  volume_id   = aws_ebs_volume.replacement[0].id
  instance_id = aws_instance.this.id
}


module "s3_bucket" {
  source  = "terraform-aws-modules/s3-bucket/aws"
  version = "5.9.1"

  create_bucket            = var.s3_settings.create_bucket
  bucket                   = local.s3_bucket_name
  block_public_acls        = true
  block_public_policy      = true
  ignore_public_acls       = true
  restrict_public_buckets  = true
  acl                      = "private"
  control_object_ownership = true
  object_ownership         = "ObjectWriter"

  server_side_encryption_configuration = {
    rule = {
      bucket_key_enabled = true
      apply_server_side_encryption_by_default = {
        sse_algorithm     = "aws:kms"
        kms_master_key_id = var.kms_key_id
      }
    }
  }
  versioning = {
    enabled = true
  }
}

resource "aws_cloudwatch_log_stream" "this" {
  count = var.cloudwatch_log_group != null ? 1 : 0

  name           = var.name
  log_group_name = var.cloudwatch_log_group
}
