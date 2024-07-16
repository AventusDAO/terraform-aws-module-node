output "instance_ip_addr" {
  value       = try(aws_instance.this.private_ip, null)
  description = "The private IP the instance gets assigned."
}

output "public_ip" {
  value       = try(aws_instance.this.public_ip, null)
  description = "The public IP the instance gets assigned."
}

output "instance_id" {
  value       = try(aws_instance.this.id, null)
  description = "The id of the instance that hosts the node."
}
