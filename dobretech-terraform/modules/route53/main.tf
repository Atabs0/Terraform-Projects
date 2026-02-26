# # Hosted Zone
# resource "aws_route53_zone" "this" {
#   name = var.domain_name

#   tags = {
#     Name        = var.domain_name
#     Environment = "production"
#     Project     = var.project_name
#   }
# }

# ADD THIS - data source to import existing zone
data "aws_route53_zone" "existing" {
  name         = var.domain_name
  private_zone = false
}

# Primary Health Check
resource "aws_route53_health_check" "primary" {
  fqdn              = var.primary_alb_dns_name
  port              = 80
  type              = "HTTP"
  resource_path     = "/index.php"
  failure_threshold = 3
  request_interval  = 30

  tags = {
    Name        = "${var.domain_name}-primary-health-check"
    Environment = "production"
    Project     = var.project_name
  }
}

# DR Health Check
resource "aws_route53_health_check" "dr" {
  fqdn              = var.dr_alb_dns_name
  port              = 80
  type              = "HTTP"
  resource_path     = "/index.php"
  failure_threshold = 3
  request_interval  = 30

  tags = {
    Name        = "${var.domain_name}-dr-health-check"
    Environment = "production"
    Project     = var.project_name
  }
}

# Primary Failover Record
resource "aws_route53_record" "primary" {
  zone_id = data.aws_route53_zone.existing.zone_id
  name    = var.domain_name
  type    = "A"

  set_identifier = "primary"

  failover_routing_policy {
    type = "PRIMARY"
  }

  alias {
    name                   = var.primary_alb_dns_name
    zone_id                = var.primary_alb_zone_id
    evaluate_target_health = true
  }

  health_check_id = aws_route53_health_check.primary.id
}

# Secondary Failover Record (DR)
resource "aws_route53_record" "secondary" {
  zone_id = data.aws_route53_zone.existing.zone_id
  name    = var.domain_name
  type    = "A"

  set_identifier = "secondary"

  failover_routing_policy {
    type = "SECONDARY"
  }

  alias {
    name                   = var.dr_alb_dns_name
    zone_id                = var.dr_alb_zone_id
    evaluate_target_health = true
  }

  health_check_id = aws_route53_health_check.dr.id
}

# WWW Subdomain Record (optional)
resource "aws_route53_record" "www" {
  zone_id = data.aws_route53_zone.existing.zone_id
  name    = "www.${var.domain_name}"
  type    = "A"

  alias {
    name                   = var.primary_alb_dns_name
    zone_id                = var.primary_alb_zone_id
    evaluate_target_health = true
  }
}