<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.0.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 3.0.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 3.0.0 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_role_ec2"></a> [role\_ec2](#module\_role\_ec2) | cloudposse/iam-role/aws | 0.19.0 |
| <a name="module_s3_bucket"></a> [s3\_bucket](#module\_s3\_bucket) | terraform-aws-modules/s3-bucket/aws | 4.1.2 |

## Resources

| Name | Type |
|------|------|
| [aws_cloudwatch_log_stream.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_log_stream) | resource |
| [aws_ebs_volume.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ebs_volume) | resource |
| [aws_instance.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/instance) | resource |
| [aws_volume_attachment.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/volume_attachment) | resource |
| [aws_ami.ubuntu](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/ami) | data source |
| [aws_iam_policy_document.additional_node_access](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document) | data source |
| [aws_iam_policy_document.s3_access](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document) | data source |
| [aws_iam_policy_document.s3_kms](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document) | data source |
| [aws_subnet.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/subnet) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_cloudwatch_log_group"></a> [cloudwatch\_log\_group](#input\_cloudwatch\_log\_group) | Cloudwatch log group to use when creating log streams | `string` | `null` | no |
| <a name="input_ec2_data_volume_settings"></a> [ec2\_data\_volume\_settings](#input\_ec2\_data\_volume\_settings) | {<br>    size = Size of the root EBS volume in GiB. Defaults to 30G.<br>    type = Type of the root EBS volume. Defaults to 'gp3'.<br>    encrypted   = Indicates whether the root EBS volume is encrypted. Defaults to true.<br>    snapshot\_id = (Optional) A snapshot to base the EBS volume off of.<br>} | <pre>object({<br>    size        = optional(number, 50)<br>    type        = optional(string, "gp3")<br>    encrypted   = optional(bool, true)<br>    snapshot_id = optional(string, null)<br>  })</pre> | <pre>{<br>  "encrypted": true,<br>  "size": 50,<br>  "snapshot_id": null,<br>  "type": "gp3"<br>}</pre> | no |
| <a name="input_ec2_settings"></a> [ec2\_settings](#input\_ec2\_settings) | {<br>  ami : "Amazon Machine Image (AMI) ID to use for the EC2 instance. Defaults to null, meaning the AMI must be specified."<br>  instance\_type = Instance type for the EC2 instance. Defaults to 't3a.medium'.<br>  key\_name = Key pair name to use for the EC2 instance. Defaults to null, meaning no key pair is used.<br>  monitoring = Indicates whether detailed monitoring is enabled for the EC2 instance. Defaults to true.<br>  subnet\_id = Subnet ID in which to launch the EC2 instance.<br>  ebs\_optimized = Indicates whether the instance is optimized for Amazon EBS I/O. Defaults to false.<br>  vpc\_security\_group\_ids = List of VPC security group IDs to associate with the EC2 instance.<br>  root\_block\_device = {<br>    volume\_size = Size of the root EBS volume in GiB. Defaults to 30.<br>    volume\_type = Type of the root EBS volume. Defaults to 'gp3'.<br>    encrypted   = Indicates whether the root EBS volume is encrypted. Defaults to true.<br>  }<br>} | <pre>object({<br>    ami                    = optional(string, null)<br>    instance_type          = optional(string, "c5a.xlarge")<br>    key_name               = optional(string, null)<br>    monitoring             = optional(bool, true)<br>    subnet_id              = string<br>    ebs_optimized          = optional(bool, false)<br>    vpc_security_group_ids = list(string)<br>    root_block_device = optional(<br>      object({<br>        volume_size = optional(number)<br>        volume_type = optional(string)<br>        encrypted   = optional(bool)<br>        }<br>      ),<br>      {<br>        volume_size = 30<br>        volume_type = "gp3"<br>        encrypted   = true<br>      }<br>    )<br>  })</pre> | n/a | yes |
| <a name="input_environment"></a> [environment](#input\_environment) | Environment to use when creating resources | `string` | n/a | yes |
| <a name="input_kms_key_id"></a> [kms\_key\_id](#input\_kms\_key\_id) | KMS key ID to use for encryption EBS volume/S3. Defaults to null, meaning the default key is used. | `string` | `null` | no |
| <a name="input_name"></a> [name](#input\_name) | Name to use when creating resources. | `string` | n/a | yes |
| <a name="input_s3_settings"></a> [s3\_settings](#input\_s3\_settings) | {<br>    create\_bucket = Create new S3 bucket for node. Default to false.<br>} | <pre>object({<br>    create_bucket = optional(bool, false)<br>  })</pre> | <pre>{<br>  "create_bucket": false<br>}</pre> | no |
| <a name="input_tags"></a> [tags](#input\_tags) | (Optional) A mapping of tags to assign to the bucket. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_instance_id"></a> [instance\_id](#output\_instance\_id) | The id of the instance that hosts the node. |
| <a name="output_instance_ip_addr"></a> [instance\_ip\_addr](#output\_instance\_ip\_addr) | The private IP the instance gets assigned. |
| <a name="output_public_ip"></a> [public\_ip](#output\_public\_ip) | The public IP the instance gets assigned. |
<!-- END_TF_DOCS -->
