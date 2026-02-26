variable "name" {
  description = "Name prefix for ALB resources (primary or dr)"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for ALB"
  type        = list(string)
}

variable "alb_sg_id" {
  description = "ALB security group ID"
  type        = string
}

variable "vpc_name" {
  description = "Name of the VPC (primary or dr)"
  type        = string
}

variable "project_name" {
  description = "Project name for tagging"
  type        = string
  default     = "dobretech"
}