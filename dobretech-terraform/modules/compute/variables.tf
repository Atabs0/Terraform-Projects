variable "name" {
  description = "Name prefix for compute resources (primary or dr)"
  type        = string
}

variable "vpc_name" {
  description = "Name of the VPC (primary or dr)"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for ASG"
  type        = list(string)
}

variable "ec2_sg_id" {
  description = "EC2 security group ID"
  type        = string
}

variable "instance_profile_name" {
  description = "IAM instance profile name for EC2"
  type        = string
}

variable "target_group_arn" {
  description = "ALB target group ARN to attach ASG to"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for launch template"
  type        = string
}

variable "project_name" {
  description = "Project name for tagging"
  type        = string
  default     = "dobretech"
}

variable "min_size" {
  description = "Minimum size of ASG"
  type        = number
  default     = 2
}

variable "max_size" {
  description = "Maximum size of ASG"
  type        = number
  default     = 4
}

variable "desired_capacity" {
  description = "Desired capacity of ASG"
  type        = number
  default     = 2
}

# Add these two missing variables
variable "bucket_name" {
  description = "S3 bucket name for photo uploads"
  type        = string
}

variable "sns_topic_arn" {
  description = "SNS topic ARN for notifications"
  type        = string
}

variable "generate_key_pair" {
  description = "Whether to generate SSH key pair"
  type        = bool
  default     = true
}