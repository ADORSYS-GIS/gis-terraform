output "vpc_id" {
  value       = module.vpc.vpc_id
  description = "The IP of the VPC"
}

output "security_group_id" {
  value       = module.vpc.default_security_group_id
  description = "The IP of the VPC"
}

output "subnet_id" {
  value       = module.vpc.public_subnets[0]
  description = "The IP of the VPC"
}