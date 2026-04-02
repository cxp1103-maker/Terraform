variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "172.16.0.0/16"
}

variable "vswitch_cidr" {
  description = "CIDR block for the VSwitch"
  type        = string
  default     = "172.16.1.0/24"
}

variable "security_group_name" {
  description = "Security group name"
  type        = string
  default     = "example-sg"
}

variable "name" {
  default = "terraform-example"
}