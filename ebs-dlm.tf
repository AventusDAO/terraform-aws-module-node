module "iam_dlm" {
  source  = "terraform-aws-modules/iam/aws//modules/iam-assumable-role"
  version = "5.44.0"

  role_name              = local.ec2_dlm_name
  create_role            = var.ec2_data_volume_dlm.enable
  allow_self_assume_role = true
  trusted_role_services = [
    "dlm.amazonaws.com"
  ]
  create_custom_role_trust_policy = true
  custom_role_trust_policy        = data.aws_iam_policy_document.dlm_backup_policy.json
  tags                            = var.tags
}

data "aws_iam_policy_document" "dlm_backup_policy" {
  statement {
    effect = "Allow"
    actions = [
      "ec2:CreateSnapshot",
      "ec2:CreateSnapshots",
      "ec2:DeleteSnapshot",
      "ec2:DescribeInstances",
      "ec2:DescribeVolumes",
      "ec2:DescribeSnapshots",
    ]
    resources = [
      aws_ebs_volume.this.arn
    ]
  }

  statement {
    effect = "Allow"
    actions = [
      "ec2:CreateTags"
    ]
    resources = [
      "arn:aws:ec2:*::snapshot/*"
    ]
  }
}

resource "aws_dlm_lifecycle_policy" "this" {
  count = var.ec2_data_volume_dlm.enable ? 1 : 0

  description        = format("%s %s", "EBS backups DLM policy for node", var.name)
  execution_role_arn = module.iam_dlm.iam_role_arn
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
    target_tags = var.tags
  }
}
