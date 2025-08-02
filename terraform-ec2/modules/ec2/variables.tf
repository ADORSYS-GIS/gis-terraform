variable "tags" {
  type = map(string)
  description = "Default Tags for all VPC items"
}

variable "name" {
  type        = string
  description = "Base Name of all this sh*t 🙈"
}

variable "az" {
  description = "Availability Zone for the VPC"
  type        = string
}

variable "security_group_id" {
  description = "The ID for the Security Group"
  type        = string
}

variable "subnet_id" {
  description = "The ID for the Subnet"
  type        = string
}

variable "public_keys" {
  type = map(string)
  description = "map of student_name → SSH public key"
}

variable "machine_types" {
  type = map(number)
  description = "map of machine type → machine count"
}

variable "spot_max_price" {
  type = string
}
