name           = "openstack-m07-y25"
region         = "eu-north-1"
spot_max_price = "0.04"
vpc_cidr       = "21.32.0.0/16"

start_cron = "0 8 * * ? *"
stop_cron  = "0 20 * * ? *"

student_public_keys = {
  principal = ""
}

machine_types = {
  "t3.small" = 2
  "t3.medium" = 1
}