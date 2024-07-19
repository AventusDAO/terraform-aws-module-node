output "ec2" {
  description = "ec2 configuration"
  values = tomap({
    instance_id = try(aws_instance.this.id, null)
    public_ip   = try(aws_instance.this.public_ip, null)
    private_ip  = try(aws_instance.this.private_ip, null)
  })
}
output "s3" {
  description = "S3 configuration"
  values = tomap({
    s3_bucket_arn                = try(module.s3_bucket.s3_bucket_arn, null)
    s3_bucket_id                 = try(module.s3_bucket.s3_bucket_id, null)
    s3_bucket_bucket_domain_name = try(module.s3_bucket.s3_bucket_bucket_domain_name, null)
  })
}
