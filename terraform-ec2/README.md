# GIS-EC2 Module

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 5.0 |

## Providers

No providers.

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_ec2"></a> [ec2](#module\_ec2) | ./modules/ec2 | n/a |
| <a name="module_scheduler"></a> [scheduler](#module\_scheduler) | ./modules/scheduler | n/a |
| <a name="module_vpc"></a> [vpc](#module\_vpc) | ./modules/vpc | n/a |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_az"></a> [az](#input\_az) | Availability Zone for the VPC | `string` | `"eu-north-1a"` | no |
| <a name="input_machine_types"></a> [machine\_types](#input\_machine\_types) | map of machine type → machine count | `map(number)` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Name of all this components 🙈 | `string` | n/a | yes |
| <a name="input_region"></a> [region](#input\_region) | n/a | `string` | `"eu-north-1"` | no |
| <a name="input_spot_max_price"></a> [spot\_max\_price](#input\_spot\_max\_price) | n/a | `string` | `"0.05"` | no |
| <a name="input_start_cron"></a> [start\_cron](#input\_start\_cron) | Cron expression for starting instances (AWS cron format) | `string` | n/a | yes |
| <a name="input_stop_cron"></a> [stop\_cron](#input\_stop\_cron) | Cron expression for stopping instances | `string` | n/a | yes |
| <a name="input_student_public_keys"></a> [student\_public\_keys](#input\_student\_public\_keys) | map of student\_name → SSH public key | `map(string)` | n/a | yes |
| <a name="input_vpc_cidr"></a> [vpc\_cidr](#input\_vpc\_cidr) | The CIDR block for the VPC | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_student_public_ips"></a> [student\_public\_ips](#output\_student\_public\_ips) | Map of student\_name → Public IP (only valid when instance is up) |
<!-- END_TF_DOCS -->