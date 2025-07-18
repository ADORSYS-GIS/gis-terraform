module "kp" {
  source  = "terraform-aws-modules/key-pair/aws"
  version = "~> 2.0"

  for_each        = var.public_keys
  public_key      = each.value
  key_name_prefix = "${var.name}-${each.key}"
}

module "aws_ec2" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "~> 6.0"

  for_each = module.kp

  associate_public_ip_address = true
  availability_zone           = var.az
  name                        = "${var.name}-${each.key}"
  ami                         = data.aws_ssm_parameter.amzn2_gp2.value
  instance_type               = var.instance_type
  key_name                    = each.value.key_pair_name
  subnet_id                   = var.subnet_id


  vpc_security_group_ids = [
    var.security_group_id
  ]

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
      GIS_Machine_ID = "${each.key}-machine"
    }
  )
}