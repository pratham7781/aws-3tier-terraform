variable "name" {
  description = "Name prefix for resources"
  type        = string
}

variable "vpc_id" {
  description = "VPC for the target group"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnets for the ALB (at least 2 AZs)"
  type        = list(string)
}

variable "alb_sg_id" {
  description = "Security group for the ALB"
  type        = string
}
