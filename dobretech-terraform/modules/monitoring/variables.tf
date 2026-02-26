variable "project_name" {
  description = "Project name for tagging"
  type        = string
  default     = "dobretech"
}

variable "primary_asg_name" {
  description = "Primary Auto Scaling Group name"
  type        = string
}

variable "dr_asg_name" {
  description = "DR Auto Scaling Group name"
  type        = string
}

variable "primary_alb_arn_suffix" {
  description = "Primary ALB ARN suffix for CloudWatch dimensions"
  type        = string
}

variable "dr_alb_arn_suffix" {
  description = "DR ALB ARN suffix for CloudWatch dimensions"
  type        = string
}

variable "primary_target_group_arn_suffix" {
  description = "Primary target group ARN suffix for CloudWatch dimensions"
  type        = string
}

variable "dr_target_group_arn_suffix" {
  description = "DR target group ARN suffix for CloudWatch dimensions"
  type        = string
}

variable "sns_topic_arn" {
  description = "SNS topic ARN for alarm notifications"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "production"
}