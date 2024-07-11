terraform {
  experiments = [module_variable_optional_attrs]
}

resource "aws_iam_role" "this" {
  name               = var.name
  assume_role_policy = <<EOF
{
  "Version": "2012-10-17",
      "Statement": [
        {
          "Action": "sts:AssumeRole",
          "Principal": {
            "Service": "ec2.amazonaws.com"
          },
          "Effect": "Allow",
          "Sid": ""
        }
      ]
}
EOF
}

resource "aws_iam_policy" "this" {
  count = var.bucket_name_access != null ? 1 : 0

  name   = var.name
  policy = <<EOF
{
  "Version": "2012-10-17",
  "Statement" : [
    {
      "Effect" : "Allow",
      "Action" : ["s3:*"],
      "Resource" : [
        "arn:aws:s3:::${var.bucket_name_access}",
        "arn:aws:s3:::${var.bucket_name_access}/*"
      ]
    }
  ]
}
EOF
}

resource "aws_iam_role_policy_attachment" "this" {
  count = var.bucket_name_access != null ? 1 : 0

  role       = aws_iam_role.this.name
  policy_arn = aws_iam_policy.this[count.index].arn
}

resource "aws_iam_role_policy_attachment" "cloudwatch" {
  role       = aws_iam_role.this.name
  policy_arn = "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"
}

resource "aws_iam_role_policy_attachment" "ssm_core" {
  role       = aws_iam_role.this.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_role_policy_attachment" "ssm_ec2" {
  role       = aws_iam_role.this.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedEC2InstanceDefaultPolicy"
}

resource "aws_iam_instance_profile" "this" {
  name = var.name
  role = aws_iam_role.this.name
}

resource "aws_instance" "this" {
  ami                    = var.ami_image_id
  instance_type          = var.instance_type
  key_name               = var.technical_account_ssh
  iam_instance_profile   = aws_iam_instance_profile.this.name
  monitoring             = true
  subnet_id              = var.subnet_id
  ebs_optimized          = var.ebs_optimized
  vpc_security_group_ids = [var.security_group_id]

  root_block_device {
    volume_size = var.root_volume_size
    volume_type = var.root_volume_type
    encrypted   = "true"
  }

  tags = {
    Name    = var.name
    Project = "AnV"
  }
}

resource "aws_ebs_volume" "this" {
  availability_zone = data.aws_subnet.this.availability_zone
  size              = var.data_volume_size
  type              = var.data_volume_type
  encrypted         = "true"
  snapshot_id       = var.data_snapshot_id
  tags = {
    Name         = var.name
    Project      = "AnV"
    VolumeBackup = "true"
  }
}

resource "aws_volume_attachment" "this" {
  device_name = "/dev/sdf"
  volume_id   = aws_ebs_volume.this.id
  instance_id = aws_instance.this.id
}

resource "aws_route53_record" "this" {
  count = var.aws_route53_zone == null ? 0 : 1

  zone_id = var.aws_route53_zone
  name    = var.name
  type    = "A"
  ttl     = "60"
  records = [aws_instance.this.private_ip]
}

data "aws_subnet" "this" {
  id = var.subnet_id
}
