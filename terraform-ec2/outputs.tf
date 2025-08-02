output "student_public_ips" {
  description = "Map of student_name → Public IP (only valid when instance is up)"
  value       = module.ec2.public_ips
}
