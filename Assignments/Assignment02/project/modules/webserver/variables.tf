variable "env_prefix" {
  description = "Environment name prefix"
  type        = string
}

variable "instance_name" {
  description = "Name of the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "ami_id" {
  description = "Amazon Linux 2023 AMI ID"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone"
  type        = string
}

variable "subnet_id" {
  description = "Public subnet ID"
  type        = string
}

variable "security_group_id" {
  description = "Security group ID"
  type        = string
}

variable "public_key" {
  description = "Path to SSH public key"
  type        = string
}

variable "script_path" {
  description = "Path to the user data script"
  type        = string
}

variable "instance_suffix" {
  description = "Instance suffix"
  type        = string
}

variable "common_tags" {
  description = "Common resource tags"
  type        = map(string)
}
