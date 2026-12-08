variable "region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Short project name used in resource names (keep it short: ALB names max 32 chars)"
  type        = string
  default     = "p1-3tier"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "instance_type" {
  description = "EC2 instance type for the app tier"
  type        = string
  default     = "t3.micro"
}

variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t3.micro"
}

variable "db_multi_az" {
  description = "Run RDS in Multi-AZ mode (standby in a second AZ). Doubles DB cost."
  type        = bool
  default     = false
}

variable "alert_email" {
  description = "Email address that receives CloudWatch alarm notifications"
  type        = string
}
