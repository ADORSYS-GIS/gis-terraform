data "archive_file" "lambda_bundle" {
  type        = "zip"
  source_file = "${path.module}/files/scheduler.py"
  output_path = "${path.module}/files/scheduler_lambda.zip"
}

module "schedule" {
  source  = "terraform-aws-modules/eventbridge/aws"
  version = "~> 4.0"

  create_schedules   = true
  create_bus         = true
  create_pipes       = false
  create_permissions = false
  create_targets     = false
  create_rules       = false

  bus_name             = "${var.name}-bus"
  attach_lambda_policy = true
  lambda_target_arns = [
    module.lambda_function.lambda_function_arn
  ]

  schedule_groups = {
    normal = {
      name_prefix = "tmp-normal-"
      tags = {
        Env = "SuperProd"
      }
    }
  }

  schedules = {
    start = {
      group_name          = "normal"
      description         = "Start schedule"
      timezone            = "Africa/Douala"
      schedule_expression = "cron(${var.start_cron})"
      arn                 = module.lambda_function.lambda_function_arn
      input = jsonencode({ "action" : "start" })
    }
    stop = {
      group_name          = "normal"
      description         = "Stop schedule"
      timezone            = "Africa/Douala"
      schedule_expression = "cron(${var.stop_cron})"
      arn                 = module.lambda_function.lambda_function_arn
      input = jsonencode({ "action" : "stop" })
    }
  }
}

module "lambda_function" {
  source  = "terraform-aws-modules/lambda/aws"
  version = "~> 8.0"

  function_name = "${var.name}-lambda"
  description   = "${var.name} awesome lambda function"
  handler       = "scheduler.lambda_handler"
  runtime       = "python3.12"

  create_role = true
  publish     = true

  trusted_entities = ["scheduler.amazonaws.com"]

  allowed_triggers = {
    AllowEventBridgeToStart = {
      service    = "scheduler"
      source_arn = module.schedule.eventbridge_schedule_arns["start"]
    }
    AllowEventBridgeToStop = {
      service    = "scheduler"
      source_arn = module.schedule.eventbridge_schedule_arns["stop"]
    }
  }

  create_package         = false
  local_existing_package = data.archive_file.lambda_bundle.output_path

  environment_variables = {
    INSTANCE_IDS = join(",", var.instance_ids)
  }
}