data "aws_subnet" "this" {
  id = var.ec2_settings.subnet_id
}
