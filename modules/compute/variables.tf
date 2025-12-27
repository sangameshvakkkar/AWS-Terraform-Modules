variable "vpc_id" {
  description = "The VPC ID where resources will be created"
  type        = string
}

variable "subnet_id" {
  description = "The Subnet ID where the instance will be deployed"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "my_ip" {
  description = "Your public IP address for SSH access (CIDR format)"
  type        = string
}

variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "common_tags" {
  description = "Mandatory tags for all resources"
  type        = map(string)
  default     = {}
}
