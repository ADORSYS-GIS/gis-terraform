locals {
  name = "gis-${var.name}"

  tags = {
    Owner = local.name,
  }
}