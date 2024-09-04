module "iam_dlm" {
  source  = "cloudposse/iam-role/aws"
  version = "0.19.0"

  enabled            = var.ec2_data_volume_dlm.enable
  namespace          = "dlm"
  stage              = var.environment
  name               = var.name
  policy_description = "DLM snpashots on node data volume access"
  role_description   = "IAM role with permissions to perform DLM snpashots on node data volume for ${var.name}"
  principals = {
    Service = ["dlm.amazonaws.com"]
  }
  managed_policy_arns = [
    "arn:aws:iam::aws:policy/service-role/AWSDataLifecycleManagerServiceRole",
  ]
  policy_document_count = 0
  tags                  = var.tags
}

resource "aws_dlm_lifecycle_policy" "this" {
  count = var.ec2_data_volume_dlm.enable ? 1 : 0

  description        = format("%s %s", "EBS backups DLM policy for node", var.name)
  execution_role_arn = module.iam_dlm.arn
  state              = "ENABLED"
  policy_details {
    resource_types = ["VOLUME"]
    schedule {
      name = format("%s %s", "daily snapshots for node", var.name)
      create_rule {
        interval      = var.ec2_data_volume_dlm.interval
        interval_unit = var.ec2_data_volume_dlm.interval_unit
        times         = var.ec2_data_volume_dlm.times
      }
      retain_rule {
        count = var.ec2_data_volume_dlm.retain_rule
      }
      tags_to_add = {
        SnapshotCreator = "DLM"
      }
      copy_tags = true
    }

    target_tags = merge(
      var.tags,
      {
        VolumeBackup = "true"
      }
    )
  }

  tags = merge(
    var.tags,
    {
      Name = format("%s %s", "EBS backups for node", var.name)
    }
  )
}
