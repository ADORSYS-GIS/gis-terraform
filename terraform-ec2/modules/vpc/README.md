# VPC Module

<!-- BEGIN_TF_DOCS -->
## Requirements

No requirements.

## Providers

No providers.

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_vpc"></a> [vpc](#module\_vpc) | terraform-aws-modules/vpc/aws | ~> 5.0 |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_az"></a> [az](#input\_az) | The AZ | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Base Name of the VPC | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Default Tags for all VPC items | `map(string)` | n/a | yes |
| <a name="input_vpc_cidr"></a> [vpc\_cidr](#input\_vpc\_cidr) | The CIDR block for the VPC | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_security_group_id"></a> [security\_group\_id](#output\_security\_group\_id) | The IP of the VPC |
| <a name="output_subnet_id"></a> [subnet\_id](#output\_subnet\_id) | The IP of the VPC |
| <a name="output_vpc_id"></a> [vpc\_id](#output\_vpc\_id) | The IP of the VPC |
<!-- END_TF_DOCS -->