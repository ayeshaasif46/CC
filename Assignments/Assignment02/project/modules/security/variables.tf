variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}

variable "env_prefix" {
  description = "Environment name prefix"
  type        = string
}

variable "my_ip" {
  description = "Management public IP address in CIDR notation"
  type        = string
}
