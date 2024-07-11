output "instance_ip_addr" {
  value       = aws_instance.this.private_ip
  description = "The private IP the instance gets assigned."
}

output "public_ip" {
  value       = aws_instance.this.public_ip
  description = "The public IP the instance gets assigned."
}

output "instance_id" {
  value       = aws_instance.this.id
  description = "The id of the instance that hosts the node."
}

output "instance_iam_role" {
  value       = aws_iam_role.this.arn
  description = "IAM ROLE ARN of the instance."
}
