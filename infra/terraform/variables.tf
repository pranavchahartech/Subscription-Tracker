# Input variables for SubSpace Terraform deployment

variable "aws_region" {
  description = "AWS region where all resources are deployed (fixed to Sydney per architecture)"
  type        = string
  default     = "ap-southeast-2"
}

variable "project_name" {
  description = "Project tag applied to all AWS resources"
  type        = string
  default     = "SubSpace"
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key on the control node (uploaded as an EC2 key pair)"
  type        = string
  default     = "~/.ssh/devops-key.pub"
}

variable "my_ip_cidr" {
  description = "CIDR block allowed to access the app (port 80) and Nagios UI (port 80); defaults to 0.0.0.0/0 for demo"
  type        = string
  default     = "0.0.0.0/0"
}

variable "app_instance_type" {
  description = "EC2 instance type for app-host (Docker + SubSpace containers + NRPE)"
  type        = string
  default     = "t3.small"
}

variable "ops_instance_type" {
  description = "EC2 instance type for ops-host (Nagios Core monitoring server)"
  type        = string
  default     = "t3.small"
}
