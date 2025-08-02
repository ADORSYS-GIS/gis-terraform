# Scheduler module

<!-- BEGIN_TF_DOCS -->
## Requirements

No requirements.

## Providers

| Name | Version |
|------|---------|
| <a name="provider_archive"></a> [archive](#provider\_archive) | n/a |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_lambda_function"></a> [lambda\_function](#module\_lambda\_function) | terraform-aws-modules/lambda/aws | ~> 8.0 |
| <a name="module_schedule"></a> [schedule](#module\_schedule) | terraform-aws-modules/eventbridge/aws | ~> 4.0 |

## Resources

| Name | Type |
|------|------|
| [archive_file.lambda_bundle](https://registry.terraform.io/providers/hashicorp/archive/latest/docs/data-sources/file) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_instance_ids"></a> [instance\_ids](#input\_instance\_ids) | List of EC2 Instance IDs to manage | `list(string)` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | Base Name of the Scheduler | `string` | n/a | yes |
| <a name="input_start_cron"></a> [start\_cron](#input\_start\_cron) | Cron expression for starting instances (AWS cron format) | `string` | n/a | yes |
| <a name="input_stop_cron"></a> [stop\_cron](#input\_stop\_cron) | Cron expression for stopping instances | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_lambda_arn"></a> [lambda\_arn](#output\_lambda\_arn) | ARN of the Lambda function |
| <a name="output_start_schedule_arn"></a> [start\_schedule\_arn](#output\_start\_schedule\_arn) | ARN of the start schedule EventBridge rule |
| <a name="output_stop_schedule_arn"></a> [stop\_schedule\_arn](#output\_stop\_schedule\_arn) | ARN of the stop schedule EventBridge rule |
<!-- END_TF_DOCS -->