output "public_ips" {
  description = "Map of student_name → Public IP (only valid when instance is up)"
  value       = {
    for name, ec2 in module.aws_ec2 :
    name => ec2.public_ip
  }
}

output "instance_ids" {
  description = "The ID of instances"
  value       = [for k, v in module.aws_ec2 : v.id]
}