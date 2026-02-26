# VPC OUTPUTS
output "primary_vpc_id" {
  description = "Primary VPC ID"
  value       = module.primary_vpc.vpc_id
}

output "dr_vpc_id" {
  description = "DR VPC ID"
  value       = module.dr_vpc.vpc_id
}

# PEERING OUTPUTS
output "vpc_peering_id" {
  description = "VPC Peering Connection ID"
  value       = module.peering.peering_connection_id
}

# S3 OUTPUTS
output "s3_bucket_name" {
  description = "S3 Bucket Name"
  value       = module.s3.bucket_id
}

output "s3_bucket_arn" {
  description = "S3 Bucket ARN"
  value       = module.s3.bucket_arn
}

# SNS OUTPUTS
output "sns_topic_arn" {
  description = "SNS Topic ARN"
  value       = module.sns.topic_arn
}

output "sns_topic_name" {
  description = "SNS Topic Name"
  value       = module.sns.topic_name
}

# IAM OUTPUTS
output "iam_instance_profile_name" {
  description = "IAM Instance Profile Name"
  value       = module.iam.instance_profile_name
}

output "iam_role_name" {
  description = "IAM Role Name"
  value       = module.iam.iam_role_name
}

# ALB OUTPUTS
output "primary_alb_dns" {
  description = "Primary ALB DNS Name"
  value       = module.primary_alb.alb_dns_name
}

output "dr_alb_dns" {
  description = "DR ALB DNS Name"
  value       = module.dr_alb.alb_dns_name
}

# ASG OUTPUTS
output "primary_asg_name" {
  description = "Primary Auto Scaling Group Name"
  value       = module.primary_compute.autoscaling_group_name
}

output "dr_asg_name" {
  description = "DR Auto Scaling Group Name"
  value       = module.dr_compute.autoscaling_group_name
}

# ROUTE53 OUTPUTS
output "route53_hosted_zone_id" {
  description = "Route53 Hosted Zone ID"
  value       = module.route53.hosted_zone_id
}

# output "route53_name_servers" {
#   description = "Route53 Name Servers"
#   value       = module.route53.hosted_zone_name_servers
# }

# MONITORING OUTPUTS
output "cloudwatch_dashboard_name" {
  description = "CloudWatch Dashboard Name"
  value       = module.monitoring.dashboard_name
}

# COMPLETE ARCHITECTURE INFO
output "application_url" {
  description = "Application URL"
  value       = "http://${var.domain_name}"
}

output "dr_application_url" {
  description = "DR Application URL (direct access)"
  value       = "http://${module.dr_alb.alb_dns_name}"
}