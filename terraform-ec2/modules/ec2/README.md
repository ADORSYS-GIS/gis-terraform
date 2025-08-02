# EC2 Module

<!-- BEGIN_TF_DOCS -->
## Requirements

No requirements.

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | n/a |
| <a name="provider_local"></a> [local](#provider\_local) | n/a |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_aws_ec2"></a> [aws\_ec2](#module\_aws\_ec2) | terraform-aws-modules/ec2-instance/aws | ~> 6.0 |
| <a name="module_kp"></a> [kp](#module\_kp) | terraform-aws-modules/key-pair/aws | ~> 2.0 |

## Resources

| Name | Type |
|------|------|
| [local_file.kp_private_keys](https://registry.terraform.io/providers/hashicorp/local/latest/docs/resources/file) | resource |
| [aws_ssm_parameter.amzn2_gp2](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/ssm_parameter) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_az"></a> [az](#input\_az) | Availability Zone for the VPC | `string` | n/a | yes |
| <a name="input_machine_types"></a> [machine\_types](#input\_machine\_types) | map of machine type → machine count | `map(number)` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Base Name of all this sh*t 🙈 | `string` | n/a | yes |
| <a name="input_public_keys"></a> [public\_keys](#input\_public\_keys) | map of student\_name → SSH public key | `map(string)` | n/a | yes |
| <a name="input_security_group_id"></a> [security\_group\_id](#input\_security\_group\_id) | The ID for the Security Group | `string` | n/a | yes |
| <a name="input_spot_max_price"></a> [spot\_max\_price](#input\_spot\_max\_price) | n/a | `string` | n/a | yes |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | The ID for the Subnet | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Default Tags for all VPC items | `map(string)` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_instance_ids"></a> [instance\_ids](#output\_instance\_ids) | The ID of instances |
| <a name="output_keypairs"></a> [keypairs](#output\_keypairs) | n/a |
| <a name="output_public_ips"></a> [public\_ips](#output\_public\_ips) | Map of student\_name → Public IP (only valid when instance is up) |
<!-- END_TF_DOCS -->