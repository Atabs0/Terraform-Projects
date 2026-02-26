# Region
variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

# VPC CIDRs
variable "primary_vpc_cidr" {
  description = "CIDR block for Primary VPC"
  type        = string
}

variable "dr_vpc_cidr" {
  description = "CIDR block for DR VPC"
  type        = string
}

# S3
variable "bucket_name" {
  description = "Name of S3 bucket for photo uploads"
  type        = string
}

# SNS
variable "sns_topic_name" {
  description = "Name of SNS topic for notifications"
  type        = string
}

variable "admin_email" {
  description = "Email address for admin notifications"
  type        = string
}

variable "user_email" {
  description = "Email address for user notifications"
  type        = string
}

# Route53
variable "domain_name" {
  description = "Domain name for Route53 hosted zone"
  type        = string
}

# AMI
variable "ami_id" {
  description = "AMI ID for launch template (Amazon Linux 2)"
  type        = string
  default     = "ami-0c1fe732b5494dc14" # Amazon Linux 2 us-east-1
}

# Project
variable "project_name" {
  description = "Project name for tagging"
  type        = string
  default     = "dobretech"
}