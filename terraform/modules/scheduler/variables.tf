variable "instance_ids" {
  type        = list(string)
  description = "List of EC2 Instance IDs to manage"
}

variable "start_cron" {
  type        = string
  description = "Cron expression for starting instances (AWS cron format)"
}

variable "stop_cron" {
  type        = string
  description = "Cron expression for stopping instances"
}

variable "name" {
  type        = string
  description = "Base Name of the Scheduler"
}