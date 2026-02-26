# IAM Role for EC2
resource "aws_iam_role" "ec2_role" {
  name = "${var.project_name}-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })

  tags = {
    Name        = "${var.project_name}-ec2-role"
    Environment = "production"
    Project     = var.project_name
  }
}

# S3 PutObject Policy
resource "aws_iam_policy" "s3_upload" {
  name        = "${var.project_name}-s3-upload-policy"
  description = "Allow EC2 to upload photos to S3 bucket"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:PutObject",
          "s3:PutObjectAcl"
        ]
        Resource = "${var.s3_bucket_arn}/uploads/*"
      }
    ]
  })
}

# SNS Publish Policy
resource "aws_iam_policy" "sns_publish" {
  name        = "${var.project_name}-sns-publish-policy"
  description = "Allow EC2 to publish notifications to SNS topic"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "sns:Publish"
        ]
        Resource = var.sns_topic_arn
      }
    ]
  })
}

# CloudWatch Agent Policy (managed)
data "aws_iam_policy" "cloudwatch_agent" {
  arn = "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"
}

# Attach S3 policy to role
resource "aws_iam_role_policy_attachment" "s3_upload" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = aws_iam_policy.s3_upload.arn
}

# Attach SNS policy to role
resource "aws_iam_role_policy_attachment" "sns_publish" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = aws_iam_policy.sns_publish.arn
}

# Attach CloudWatch policy to role
resource "aws_iam_role_policy_attachment" "cloudwatch_agent" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = data.aws_iam_policy.cloudwatch_agent.arn
}

# Instance Profile
resource "aws_iam_instance_profile" "ec2_profile" {
  name = "${var.project_name}-instance-profile"
  role = aws_iam_role.ec2_role.name

  tags = {
    Name        = "${var.project_name}-instance-profile"
    Environment = "production"
    Project     = var.project_name
  }
}