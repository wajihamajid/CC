variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "project_name" {
  type    = string
  default = "project3-gitea"
}

variable "environment" {
  type    = string
  default = "dev"
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be dev, staging, or prod."
  }
}

variable "admin_cidr" {
  type        = string
  description = "Administrator public IP in CIDR notation (e.g. 203.0.113.10/32)"
  validation {
    condition     = can(cidrhost(var.admin_cidr, 0)) && var.admin_cidr != "0.0.0.0/0"
    error_message = "admin_cidr must be a valid specific CIDR block and cannot be 0.0.0.0/0."
  }
}

variable "instance_type" {
  type    = string
  default = "t3.small"
  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium", "t2.micro", "t2.small"], var.instance_type)
    error_message = "Allowed instance types: t2.micro, t2.small, t3.micro, t3.small, t3.medium."
  }
}

variable "key_name" {
  type        = string
  description = "Existing AWS EC2 Key Pair name"
}

variable "owner_tag" {
  type    = string
  default = "wajihamajid"
}
