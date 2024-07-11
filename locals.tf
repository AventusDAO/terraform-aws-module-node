locals {
  ec2_instance_profile_name = format("%s-%s-%s", var.name, "node", var.environment)
  s3_bucket_name            = format("%s-%s-%s", var.name, "node", var.environment)
  s3_bucket_arn             = var.s3_settings.create_bucket ? module.s3_bucket.s3_bucket_arn : var.s3_settings.use_existing_bucket ? "arn:aws:s3:::${var.s3_settings.existing_s3_bucket_name}" : null
  setup_s3_policy           = var.s3_settings.create_bucket ? module.s3_bucket.s3_bucket_arn : var.s3_settings.use_existing_bucket ? true : false
  setup_s3_kms_policy       = local.setup_s3_policy && var.kms_key_id != null ? true : false
}
