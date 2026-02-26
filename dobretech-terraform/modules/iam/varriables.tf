variable "project_name" {
  description = "Project name for tagging"
  type        = string
  default     = "dobretech"
}

variable "s3_bucket_arn" {
  description = "ARN of S3 bucket for photo uploads"
  type        = string
}

variable "sns_topic_arn" {
  description = "ARN of SNS topic for notifications"
  type        = string
}