# output "instance_public_ip" {
#   value = aws_instance.web_server.public_ip
# }

# output "instance_public_dns" {
#   value = aws_instance.web_server.public_dns
# }

output "private_key_path" {
  value       = local_file.private_key_file.filename
  description = "Path to the SSH private key file"
}