data "aws_iam_policy_document" "s3_access" {
  count = local.setup_s3_policy ? 1 : 0

  statement {
    actions = [
      "s3:ListAllMyBuckets",
      "s3:GetBucketLocation",
    ]
    resources = [
      "*",
    ]
  }

  statement {
    actions = [
      "s3:ListBucket",
    ]
    resources = [
      module.s3_bucket.s3_bucket_arn,
    ]
  }

  statement {
    actions = [
      "s3:*Object",
      "s3:*ObjectAcl",
    ]
    resources = [
      "${module.s3_bucket.s3_bucket_arn}/*",
    ]
  }
}

data "aws_iam_policy_document" "s3_kms" {
  count = local.setup_s3_kms_policy ? 1 : 0

  statement {
    actions = [
      "kms:ReEncrypt",
      "kms:GenerateDataKey*",
      "kms:Encrypt",
      "kms:Decrypt"
    ]
    resources = [
      var.kms_key_id,
    ]
  }
}

data "aws_iam_policy_document" "additional_node_access" {
  source_policy_documents = concat(
    local.setup_s3_policy ? [data.aws_iam_policy_document.s3_access[0].json] : [],
    local.setup_s3_kms_policy ? [data.aws_iam_policy_document.s3_kms[0].json] : []
  )
}
