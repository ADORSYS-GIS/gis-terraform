module "vpc" {
  source = "./modules/vpc"

  name     = "${local.name}-vpc"
  vpc_cidr = var.vpc_cidr
  az       = var.az

  tags = merge(local.tags, {
    GIS_VPC = "true"
  })
}

module "ec2" {
  source = "./modules/ec2"

  name              = "${local.name}-ec2"
  az                = var.az
  security_group_id = module.vpc.security_group_id
  subnet_id         = module.vpc.subnet_id
  public_keys       = var.student_public_keys
  machine_types     = var.machine_types
  spot_max_price    = var.spot_max_price

  tags = merge(local.tags, {
    GIS_EC2 = "true"
  })
}

module "scheduler" {
  source = "./modules/scheduler"

  name         = "${local.name}-scheduler"
  instance_ids = module.ec2.instance_ids
  start_cron   = var.start_cron
  stop_cron    = var.stop_cron
}
