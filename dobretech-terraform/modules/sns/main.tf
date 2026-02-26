# SNS Topic
resource "aws_sns_topic" "this" {
  name = var.topic_name

  tags = {
    Name        = var.topic_name
    Environment = "production"
    Project     = var.project_name
  }
}

# Admin Email Subscription
resource "aws_sns_topic_subscription" "admin" {
  topic_arn = aws_sns_topic.this.arn
  protocol  = "email"
  endpoint  = var.admin_email
}

# User Email Subscription
resource "aws_sns_topic_subscription" "user" {
  topic_arn = aws_sns_topic.this.arn
  protocol  = "email"
  endpoint  = var.user_email
}