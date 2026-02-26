variable "domain_name" {
  description = "Domain name for Route53 hosted zone"
  type        = string
}

variable "primary_alb_dns_name" {
  description = "Primary ALB DNS name"
  type        = string
}

variable "primary_alb_zone_id" {
  description = "Primary ALB hosted zone ID"
  type        = string
}

variable "dr_alb_dns_name" {
  description = "DR ALB DNS name"
  type        = string
}

variable "dr_alb_zone_id" {
  description = "DR ALB hosted zone ID"
  type        = string
}

variable "project_name" {
  description = "Project name for tagging"
  type        = string
  default     = "dobretech"
}