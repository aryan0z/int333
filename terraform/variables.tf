variable "aws_region" {
  description = "AWS region for the lab."
  type        = string
  default     = "ap-south-1"
}

variable "ami_id" {
  description = "Ubuntu Server AMI ID valid in aws_region. Set this explicitly."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Name of an existing EC2 key pair."
  type        = string
}

variable "admin_cidr" {
  description = "Your administrator public IPv4 CIDR, e.g. 203.0.113.10/32."
  type        = string

  validation {
    condition     = can(cidrhost(var.admin_cidr, 0)) && can(regex("/32$", var.admin_cidr))
    error_message = "admin_cidr must be a valid single IPv4 address with /32."
  }
}

variable "project_name" {
  description = "Name prefix used for resources."
  type        = string
  default     = "devops-config-mgmt"
}
