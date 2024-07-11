<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.3.8 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 5.31.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 5.31.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [aws_ebs_volume.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ebs_volume) | resource |
| [aws_iam_instance_profile.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_instance_profile) | resource |
| [aws_iam_policy.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_policy) | resource |
| [aws_iam_role.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role) | resource |
| [aws_iam_role_policy_attachment.cloudwatch](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_iam_role_policy_attachment.ssm_core](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_iam_role_policy_attachment.ssm_ec2](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_iam_role_policy_attachment.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_instance.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/instance) | resource |
| [aws_route53_record.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route53_record) | resource |
| [aws_volume_attachment.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/volume_attachment) | resource |
| [aws_subnet.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/subnet) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_ami_image_id"></a> [ami\_image\_id](#input\_ami\_image\_id) | AWS AMI image ID | `string` | n/a | yes |
| <a name="input_aws_route53_zone"></a> [aws\_route53\_zone](#input\_aws\_route53\_zone) | A route53 zone to create a dns entry for the node | `string` | `null` | no |
| <a name="input_bucket_name_access"></a> [bucket\_name\_access](#input\_bucket\_name\_access) | (Optional) Bucket name the node needs access to. | `string` | `null` | no |
| <a name="input_data_snapshot_id"></a> [data\_snapshot\_id](#input\_data\_snapshot\_id) | (Optional) Data volume snapshot-id to use during creation. | `string` | `""` | no |
| <a name="input_data_volume_size"></a> [data\_volume\_size](#input\_data\_volume\_size) | (Optional) Size of data volume in GB. | `number` | `40` | no |
| <a name="input_data_volume_type"></a> [data\_volume\_type](#input\_data\_volume\_type) | (Optional) root volume type (standard, gp2, gp3, io1, io2, sc1, st1) | `string` | `"gp2"` | no |
| <a name="input_ebs_optimized"></a> [ebs\_optimized](#input\_ebs\_optimized) | (Optional) whether to ebs optimize or not. | `bool` | `false` | no |
| <a name="input_instance_type"></a> [instance\_type](#input\_instance\_type) | (Optional) EC2 Instance type. | `string` | `"t3a.medium"` | no |
| <a name="input_name"></a> [name](#input\_name) | The name of the node. | `string` | n/a | yes |
| <a name="input_root_volume_size"></a> [root\_volume\_size](#input\_root\_volume\_size) | (Optional) Size of root volume in GB. | `string` | `"30"` | no |
| <a name="input_root_volume_type"></a> [root\_volume\_type](#input\_root\_volume\_type) | (Optional) root volume type (standard, gp2, gp3, io1, io2, sc1, st1) | `string` | `"gp2"` | no |
| <a name="input_security_group_id"></a> [security\_group\_id](#input\_security\_group\_id) | ID of security group attached to the instance. | `string` | n/a | yes |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | VPC Subnet ID to launch in. | `string` | n/a | yes |
| <a name="input_technical_account_ssh"></a> [technical\_account\_ssh](#input\_technical\_account\_ssh) | (Optional) SSH Key name. | `string` | `"eg-test"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_instance_iam_role"></a> [instance\_iam\_role](#output\_instance\_iam\_role) | IAM ROLE ARN of the instance. |
| <a name="output_instance_id"></a> [instance\_id](#output\_instance\_id) | The id of the instance that hosts the node. |
| <a name="output_instance_ip_addr"></a> [instance\_ip\_addr](#output\_instance\_ip\_addr) | The private IP the instance gets assigned. |
| <a name="output_public_ip"></a> [public\_ip](#output\_public\_ip) | The public IP the instance gets assigned. |
<!-- END_TF_DOCS -->
