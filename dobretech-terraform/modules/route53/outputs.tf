output "hosted_zone_id" {
  description = "Route53 hosted zone ID"
  value       = data.aws_route53_zone.existing.zone_id
}

output "hosted_zone_name" {
  description = "Route53 hosted zone name"
  value       = data.aws_route53_zone.existing.name
}

# output "hosted_zone_name_servers" {
#   description = "Route53 hosted zone name servers"
#   value       = aws_route53_zone.this.name_servers
# }

output "primary_health_check_id" {
  description = "Primary health check ID"
  value       = aws_route53_health_check.primary.id
}

output "dr_health_check_id" {
  description = "DR health check ID"
  value       = aws_route53_health_check.dr.id
}

output "primary_record_fqdn" {
  description = "Primary record FQDN"
  value       = aws_route53_record.primary.fqdn
}

output "secondary_record_fqdn" {
  description = "Secondary record FQDN"
  value       = aws_route53_record.secondary.fqdn
}