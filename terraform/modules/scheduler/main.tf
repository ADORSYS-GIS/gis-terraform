data "archive_file" "lambda_bundle" {
  type        = "zip"
  source_file = "${path.module}/files/scheduler.py"
  output_path = "${path.module}/files/scheduler_lambda.zip"
}

module "schedule" {
  source = "terraform-aws-modules/eventbridge/aws"

  create_schedules   = true
  create_bus         = false
  create_pipes       = false
  create_permissions = false
  create_targets     = false
  create_rules       = false

  schedules = {
    start = {
      description         = "Start schedule"
      timezone            = "Africa/Douala"
      schedule_expression = "cron(${var.start_cron})"
      arn                 = module.lambda_function.lambda_function_arn
    }
    stop = {
      description         = "Stop schedule"
      timezone            = "Africa/Douala"
      schedule_expression = "cron(${var.stop_cron})"
      arn                 = module.lambda_function.lambda_function_arn
    }
  }
}

module "lambda_function" {
  source = "terraform-aws-modules/lambda/aws"

  function_name = "${var.name}-lambda"
  description   = "${var.name} awesome lambda function"
  handler       = "scheduler.lambda_handler"
  runtime       = "python3.12"

  create_role = true

  publish = true

  allowed_triggers = {
    AllowEventBridgeToStart = {
      service       = "events"
      action        = "lambda:InvokeFunction"
      source_arn    = module.schedule.eventbridge_schedule_arns["start"]
      function_name = module.lambda_function.lambda_function_name
      principal     = "events.amazonaws.com"
    }
    AllowEventBridgeToStop = {
      service       = "events"
      action        = "lambda:InvokeFunction"
      source_arn    = module.schedule.eventbridge_schedule_arns["stop"]
      function_name = module.lambda_function.lambda_function_name
      principal     = "events.amazonaws.com"
    }
  }

  create_package         = false
  local_existing_package = data.archive_file.lambda_bundle.output_path

  environment_variables = {
    INSTANCE_IDS = join(",", var.instance_ids)
  }
}