variable "topic_name" {
  description = "Name of the SNS topic for notifications"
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

variable "project_name" {
  description = "Project name for tagging"
  type        = string
  default     = "dobretech"
}