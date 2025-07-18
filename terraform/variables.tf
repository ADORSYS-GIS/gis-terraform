variable "region" {
  type    = string
  default = "eu-north-1"
}

variable "name" {
  type        = string
  description = "Name of all this components 🙈"
}

variable "az" {
  description = "Availability Zone for the VPC"
  type        = string
  default     = "eu-north-1a"
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "student_public_keys" {
  type = map(string)
  description = "map of student_name → SSH public key"
}

variable "instance_type" {
  type        = string
  default     = "t3.medium"
  description = "must be c5.xlarge, t2.medium or t3.medium"

  validation {
    condition = contains(["t2.medium", "t3.medium", "c5.xlarge"], var.instance_type)
    error_message = "instance_type must be c5.xlarge, t2.medium or t3.medium"
  }
}

variable "spot_max_price" {
  type    = string
  default = "0.05"
}

variable "start_cron" {
  type        = string
  description = "Cron expression for starting instances (AWS cron format)"
}

variable "stop_cron" {
  type        = string
  description = "Cron expression for stopping instances"
}