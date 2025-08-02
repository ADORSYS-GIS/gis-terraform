module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 5.0"

  name = "${var.name}-vpc"
  cidr = var.vpc_cidr
  azs = [var.az]

  enable_nat_gateway = false

  default_security_group_name = "${var.name}-sg"

  public_subnets = [cidrsubnet(var.vpc_cidr, 6, 3)]

  default_security_group_ingress = [
    {
      from_port   = 1022
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = "0.0.0.0/0"
      description = "SSH for students"
    }
  ]

  default_security_group_egress = [
    {
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = "0.0.0.0/0"
      description = "All outbound"
    }
  ]

  tags = merge(
    var.tags,
    {}
  )
}
