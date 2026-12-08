variable "name" {
  description = "Name prefix for resources"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "private_app_subnet_ids" {
  description = "Private subnets for the app servers"
  type        = list(string)
}

variable "app_sg_id" {
  description = "Security group for the app servers"
  type        = string
}

variable "target_group_arn" {
  description = "ALB target group to register instances with"
  type        = string
}

variable "min_size" {
  description = "Minimum number of instances"
  type        = number
  default     = 2
}

variable "max_size" {
  description = "Maximum number of instances"
  type        = number
  default     = 4
}

variable "desired_capacity" {
  description = "Initial number of instances"
  type        = number
  default     = 2
}
