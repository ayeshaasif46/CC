variable "aws_region" {
  description = "AWS region for deployment"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone for deployment"
  type        = string
}

variable "ami_id" {
  description = "Amazon Linux 2023 AMI ID"
  type        = string
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string

  validation {
    condition     = can(cidrhost(var.vpc_cidr_block, 0))
    error_message = "Enter a valid VPC CIDR block."
  }
}

variable "subnet_cidr_block" {
  description = "CIDR block for the public subnet"
  type        = string

  validation {
    condition     = can(cidrhost(var.subnet_cidr_block, 0))
    error_message = "Enter a valid subnet CIDR block."
  }
}

variable "env_prefix" {
  description = "Unique environment prefix"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "public_key" {
  description = "Path to the SSH public key"
  type        = string
}

variable "backend_servers" {
  description = "Configuration for Apache backend servers"

  type = list(object({
    name        = string
    suffix      = string
    script_path = string
  }))
}
