variable "tags" {
  type = map(string)
  description = "Default Tags for all VPC items"
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "az" {
  description = "The AZ "
  type        = string
}

variable "name" {
  description = "Base Name of the VPC"
  type        = string
}