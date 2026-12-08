variable "name" {
  description = "Name prefix for resources"
  type        = string
}

variable "db_subnet_ids" {
  description = "Isolated DB subnets (at least 2 AZs)"
  type        = list(string)
}

variable "db_sg_id" {
  description = "Security group for RDS"
  type        = string
}

variable "instance_class" {
  description = "RDS instance class"
  type        = string
}

variable "multi_az" {
  description = "Enable Multi-AZ standby"
  type        = bool
}
