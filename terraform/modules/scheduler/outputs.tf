output "lambda_arn" {
  value       = module.lambda_function.lambda_function_arn
  description = "ARN of the Lambda function"
}

output "start_schedule_arn" {
  value       = module.schedule.eventbridge_schedule_arns["start"]
  description = "ARN of the start schedule EventBridge rule"
}

output "stop_schedule_arn" {
  value       = module.schedule.eventbridge_schedule_arns["stop"]
  description = "ARN of the stop schedule EventBridge rule"
}