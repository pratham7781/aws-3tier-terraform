variable "name" {
  description = "Name prefix for resources"
  type        = string
}

variable "alert_email" {
  description = "Email for alarm notifications"
  type        = string
}

variable "asg_name" {
  description = "Auto Scaling Group to monitor"
  type        = string
}

variable "alb_arn_suffix" {
  description = "ALB ARN suffix for CloudWatch dimensions"
  type        = string
}

variable "target_group_arn_suffix" {
  description = "Target group ARN suffix for CloudWatch dimensions"
  type        = string
}

variable "db_instance_id" {
  description = "RDS instance identifier"
  type        = string
}
