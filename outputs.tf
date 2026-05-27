output "enabled" {
  description = "Whether the module is enabled"
  value       = local.enabled
}

output "instance_id" {
  description = "ID of the EC2 instance"
  value       = module.instance.id
}

output "instance_arn" {
  description = "ARN of the EC2 instance"
  value       = module.instance.arn
}

output "private_ip" {
  description = "Private IP of the instance"
  value       = module.instance.private_ip
}

output "public_ip" {
  description = "Public IP of the instance (if assigned)"
  value       = module.instance.public_ip
}

output "role_arn" {
  description = "ARN of the instance IAM role"
  value       = module.role.role_arn
}

output "instance_profile_name" {
  description = "Name of the instance profile"
  value       = module.instance_profile.instance_profile_name
}
