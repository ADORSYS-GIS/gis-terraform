module "kp" {
  source  = "terraform-aws-modules/key-pair/aws"
  version = "~> 2.0"

  count = length(local.keypairs)

  public_key         = local.keypairs[count.index].public_key
  key_name_prefix    = local.keypairs[count.index].prefix_
  create_private_key = local.keypairs[count.index].public_key == ""
}

module "aws_ec2" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "~> 6.0"

  count = length(local.instances)

  associate_public_ip_address = true
  availability_zone           = var.az
  ami                         = data.aws_ssm_parameter.amzn2_gp2.value
  instance_type               = local.instances[count.index].instance_type
  key_name                    = local.instances[count.index].kp_name
  name                        = local.instances[count.index].instance_name
  subnet_id                   = var.subnet_id

  vpc_security_group_ids = [
    var.security_group_id
  ]

  create_security_group = false

  root_block_device = {
    size                  = 100
    type                  = "gp2"
    delete_on_termination = true
  }

  monitoring = false
  spot_price = var.spot_max_price

  tags = merge(
    var.tags,
    {
      GIS_Machine_ID = "${local.instances[count.index].instance_name}-machine"
    }
  )
}

resource "local_file" "kp_private_keys" {
  count = length(local.keypairs)

  # Only write a file if we actually created a private key
  # (module.kp[count.index].private_key will be "" if create_private_key=false)
  # You can filter that with a dynamic 'if' in Terraform 1.4+, or just let
  # it create empty files and handle that elsewhere.

  content         = module.kp[count.index].private_key_pem
  filename        = "${path.module}/keys/${module.kp[count.index].key_pair_name}.pem"
  file_permission = "0600"
}
