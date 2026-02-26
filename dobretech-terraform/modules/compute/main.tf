
# SSH Key Pair (add this at the top of the file)
resource "tls_private_key" "generated" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "generated" {
  key_name   = "${var.name}-keypair"
  public_key = tls_private_key.generated.public_key_openssh

  tags = {
    Name = "${var.name}-keypair"
  }
}

resource "local_file" "private_key" {
  content              = tls_private_key.generated.private_key_pem
  filename             = "${path.module}/${var.name}-keypair.pem"
  file_permission      = "0400"
}

# Data source for current region
data "aws_region" "current" {}

# Launch Template
resource "aws_launch_template" "this" {
  name_prefix   = "${var.name}-lt-"
  image_id      = var.ami_id
  instance_type = "t3.micro"
  key_name      = aws_key_pair.generated.key_name
  iam_instance_profile {
    name = var.instance_profile_name
  }

  vpc_security_group_ids = [var.ec2_sg_id]

  user_data = base64encode(templatefile("${path.module}/user_data.sh", {
    bucket_name   = var.bucket_name,
    sns_topic_arn = var.sns_topic_arn,
    region        = data.aws_region.current.name
  }))

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name        = "${var.name}-ec2"
      Environment = "production"
      Project     = var.project_name
      VPC         = var.vpc_name
    }
  }

  tag_specifications {
    resource_type = "volume"
    tags = {
      Name        = "${var.name}-ebs"
      Environment = "production"
      Project     = var.project_name
    }
  }

  tags = {
    Name        = "${var.name}-lt"
    Environment = "production"
    Project     = var.project_name
  }
}

# Auto Scaling Group
resource "aws_autoscaling_group" "this" {
  name               = "${var.name}-asg"
  vpc_zone_identifier = var.private_subnet_ids
  desired_capacity   = var.desired_capacity
  min_size           = var.min_size
  max_size           = var.max_size

  launch_template {
    id      = aws_launch_template.this.id
    version = "$Latest"
  }

  target_group_arns = [var.target_group_arn]

  health_check_type         = "ELB"
  health_check_grace_period = 300

  tag {
    key                 = "Name"
    value               = "${var.name}-asg"
    propagate_at_launch = true
  }

  tag {
    key                 = "Environment"
    value               = "production"
    propagate_at_launch = true
  }

  tag {
    key                 = "Project"
    value               = var.project_name
    propagate_at_launch = true
  }

  tag {
    key                 = "VPC"
    value               = var.vpc_name
    propagate_at_launch = true
  }

  depends_on = [aws_launch_template.this]
}

# Auto Scaling Policy - Scale Up
resource "aws_autoscaling_policy" "scale_up" {
  name                   = "${var.name}-scale-up"
  scaling_adjustment     = 1
  adjustment_type        = "ChangeInCapacity"
  cooldown               = 300
  autoscaling_group_name = aws_autoscaling_group.this.name
}

# Auto Scaling Policy - Scale Down
resource "aws_autoscaling_policy" "scale_down" {
  name                   = "${var.name}-scale-down"
  scaling_adjustment     = -1
  adjustment_type        = "ChangeInCapacity"
  cooldown               = 300
  autoscaling_group_name = aws_autoscaling_group.this.name
}
