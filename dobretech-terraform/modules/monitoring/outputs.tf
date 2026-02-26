output "primary_cpu_alarm_arn" {
  description = "Primary CPU high alarm ARN"
  value       = aws_cloudwatch_metric_alarm.primary_cpu_high.arn
}

output "primary_unhealthy_hosts_alarm_arn" {
  description = "Primary unhealthy hosts alarm ARN"
  value       = aws_cloudwatch_metric_alarm.primary_unhealthy_hosts.arn
}

output "dr_cpu_alarm_arn" {
  description = "DR CPU high alarm ARN"
  value       = aws_cloudwatch_metric_alarm.dr_cpu_high.arn
}

output "dr_unhealthy_hosts_alarm_arn" {
  description = "DR unhealthy hosts alarm ARN"
  value       = aws_cloudwatch_metric_alarm.dr_unhealthy_hosts.arn
}

output "dashboard_name" {
  description = "CloudWatch dashboard name"
  value       = aws_cloudwatch_dashboard.main.dashboard_name
}

# output "scaling_notifications_topic_arn" {
#   description = "SNS topic ARN for scaling notifications"
#   value       = aws_sns_topic.scaling_notifications.arn
# }