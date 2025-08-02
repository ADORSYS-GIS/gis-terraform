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

variable "machine_types" {
  type = map(number)
  description = "map of machine type → machine count"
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