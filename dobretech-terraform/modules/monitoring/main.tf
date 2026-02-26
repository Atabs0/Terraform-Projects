# PRIMARY VPC ALARMS
########################################

# Primary ASG - High CPU Alarm
resource "aws_cloudwatch_metric_alarm" "primary_cpu_high" {
  alarm_name          = "${var.project_name}-primary-cpu-high"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 70
  alarm_description   = "This metric monitors primary EC2 CPU utilization"
  alarm_actions       = [var.sns_topic_arn]
  ok_actions          = [var.sns_topic_arn]
  insufficient_data_actions = [var.sns_topic_arn]

  dimensions = {
    AutoScalingGroupName = var.primary_asg_name
  }

  tags = {
    Name        = "${var.project_name}-primary-cpu-high"
    Environment = var.environment
    Project     = var.project_name
  }
}

# Primary ALB - Unhealthy Hosts Alarm
resource "aws_cloudwatch_metric_alarm" "primary_unhealthy_hosts" {
  alarm_name          = "${var.project_name}-primary-unhealthy-hosts"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "UnHealthyHostCount"
  namespace           = "AWS/ApplicationELB"
  period              = 60
  statistic           = "Average"
  threshold           = 0
  alarm_description   = "This metric monitors primary ALB unhealthy hosts"
  alarm_actions       = [var.sns_topic_arn]
  ok_actions          = [var.sns_topic_arn]

  dimensions = {
    TargetGroup  = var.primary_target_group_arn_suffix
    LoadBalancer = var.primary_alb_arn_suffix
  }

  tags = {
    Name        = "${var.project_name}-primary-unhealthy-hosts"
    Environment = var.environment
    Project     = var.project_name
  }
}

# Primary ALB - 5XX Error Rate Alarm
resource "aws_cloudwatch_metric_alarm" "primary_5xx_errors" {
  alarm_name          = "${var.project_name}-primary-5xx-errors"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "HTTPCode_Target_5XX_Count"
  namespace           = "AWS/ApplicationELB"
  period              = 60
  statistic           = "Sum"
  threshold           = 10
  alarm_description   = "This metric monitors primary ALB 5XX errors"
  alarm_actions       = [var.sns_topic_arn]
  ok_actions          = [var.sns_topic_arn]

  dimensions = {
    TargetGroup  = var.primary_target_group_arn_suffix
    LoadBalancer = var.primary_alb_arn_suffix
  }

  tags = {
    Name        = "${var.project_name}-primary-5xx-errors"
    Environment = var.environment
    Project     = var.project_name
  }
}

# Primary ALB - Low Request Count Alarm (potential outage)
resource "aws_cloudwatch_metric_alarm" "primary_low_requests" {
  alarm_name          = "${var.project_name}-primary-low-requests"
  comparison_operator = "LessThanThreshold"
  evaluation_periods  = 5
  metric_name         = "RequestCount"
  namespace           = "AWS/ApplicationELB"
  period              = 60
  statistic           = "Sum"
  threshold           = 10
  alarm_description   = "This metric monitors primary ALB request count - potential outage"
  alarm_actions       = [var.sns_topic_arn]
  ok_actions          = [var.sns_topic_arn]

  dimensions = {
    LoadBalancer = var.primary_alb_arn_suffix
  }

  tags = {
    Name        = "${var.project_name}-primary-low-requests"
    Environment = var.environment
    Project     = var.project_name
  }
}

# DR VPC ALARMS
########################################

# DR ASG - High CPU Alarm
resource "aws_cloudwatch_metric_alarm" "dr_cpu_high" {
  alarm_name          = "${var.project_name}-dr-cpu-high"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 70
  alarm_description   = "This metric monitors DR EC2 CPU utilization"
  alarm_actions       = [var.sns_topic_arn]
  ok_actions          = [var.sns_topic_arn]
  insufficient_data_actions = [var.sns_topic_arn]

  dimensions = {
    AutoScalingGroupName = var.dr_asg_name
  }

  tags = {
    Name        = "${var.project_name}-dr-cpu-high"
    Environment = var.environment
    Project     = var.project_name
  }
}

# DR ALB - Unhealthy Hosts Alarm
resource "aws_cloudwatch_metric_alarm" "dr_unhealthy_hosts" {
  alarm_name          = "${var.project_name}-dr-unhealthy-hosts"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "UnHealthyHostCount"
  namespace           = "AWS/ApplicationELB"
  period              = 60
  statistic           = "Average"
  threshold           = 0
  alarm_description   = "This metric monitors DR ALB unhealthy hosts"
  alarm_actions       = [var.sns_topic_arn]
  ok_actions          = [var.sns_topic_arn]

  dimensions = {
    TargetGroup  = var.dr_target_group_arn_suffix
    LoadBalancer = var.dr_alb_arn_suffix
  }

  tags = {
    Name        = "${var.project_name}-dr-unhealthy-hosts"
    Environment = var.environment
    Project     = var.project_name
  }
}

# DR ALB - 5XX Error Rate Alarm
resource "aws_cloudwatch_metric_alarm" "dr_5xx_errors" {
  alarm_name          = "${var.project_name}-dr-5xx-errors"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "HTTPCode_Target_5XX_Count"
  namespace           = "AWS/ApplicationELB"
  period              = 60
  statistic           = "Sum"
  threshold           = 10
  alarm_description   = "This metric monitors DR ALB 5XX errors"
  alarm_actions       = [var.sns_topic_arn]
  ok_actions          = [var.sns_topic_arn]

  dimensions = {
    TargetGroup  = var.dr_target_group_arn_suffix
    LoadBalancer = var.dr_alb_arn_suffix
  }

  tags = {
    Name        = "${var.project_name}-dr-5xx-errors"
    Environment = var.environment
    Project     = var.project_name
  }
}

# GLOBAL DASHBOARD
########################################

# CloudWatch Dashboard
resource "aws_cloudwatch_dashboard" "main" {
  dashboard_name = "${var.project_name}-dashboard"

  dashboard_body = jsonencode({
    widgets = [
      {
        type = "metric"
        x    = 0
        y    = 0
        width = 12
        height = 6
        properties = {
          view = "timeSeries"
          stacked = false
          metrics = [
            [ "AWS/EC2", "CPUUtilization", { stat = "Average", label = "Primary CPU" } ],
            [ ".", "CPUUtilization", { stat = "Average", label = "DR CPU" } ]
          ]
          region = "us-east-1"
          title = "EC2 CPU Utilization - Primary vs DR"
          period = 300
        }
      }
    ]
  })
}

# # SNS Topic for ASG Scaling Notifications
# resource "aws_sns_topic" "scaling_notifications" {
#   name = "${var.project_name}-scaling-notifications"

#   tags = {
#     Name        = "${var.project_name}-scaling-notifications"
#     Environment = var.environment
#     Project     = var.project_name
#   }
# }

# # Subscribe SNS topic to existing email notifications
# resource "aws_sns_topic_subscription" "scaling_email" {
#   topic_arn = aws_sns_topic.scaling_notifications.arn
#   protocol  = "email"
#   endpoint  = var.sns_topic_arn # This will be the email from root SNS module
# }