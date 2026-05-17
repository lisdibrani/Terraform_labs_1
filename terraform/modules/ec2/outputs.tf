output "instance_id" {
  description = "Instance ID"
  value       = try(aws_instance.main[0].id, "")
}

output "instance_public_ip" {
  description = "Instance public IP"
  value       = try(aws_instance.main[0].public_ip, "")
}

output "instance_private_ip" {
  description = "Instance private IP"
  value       = try(aws_instance.main[0].private_ip, "")
}

output "instance_ids" {
  description = "List of instance IDs"
  value       = [for instance in aws_instance.main : instance.id]
}
