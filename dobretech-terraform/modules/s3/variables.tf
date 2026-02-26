variable "bucket_name" {
  description = "Name of the S3 bucket for photo uploads"
  type        = string
}

variable "project_name" {
  description = "Project name for tagging"
  type        = string
  default     = "dobretech"
}