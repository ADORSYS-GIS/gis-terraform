output "public_ips" {
  description = "Map of student_name → Public IP (only valid when instance is up)"
  value       = {
    for i, value in local.instances :
    value.instance_name => {
      ip  = module.aws_ec2[i].public_ip
      dns = module.aws_ec2[i].public_dns
      kp  = "${value.kp_name}.pem"
    }
  }
}

output "instance_ids" {
  description = "The ID of instances"
  value       = [for k, v in module.aws_ec2 : v.id]
}

output "keypairs" {
  value = [
    for i in module.kp : {
      name           = i.key_pair_name
      public_key_pem = i.public_key_pem
      public_key_pem = i.public_key_pem
    }
  ]
}