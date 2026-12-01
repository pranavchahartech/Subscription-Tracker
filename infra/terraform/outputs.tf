# Terraform outputs for SubSpace infrastructure

output "app_host_public_ip" {
  description = "Elastic Public IPv4 address of app-host (SubSpace web app on port 80)"
  value       = aws_eip.app_host.public_ip
}

output "app_host_private_ip" {
  description = "Private VPC IPv4 address of app-host (used by Ansible and Nagios NRPE)"
  value       = aws_instance.app_host.private_ip
}

output "ops_host_public_ip" {
  description = "Elastic Public IPv4 address of ops-host (Nagios web UI on http://<ip>/nagios4)"
  value       = aws_eip.ops_host.public_ip
}

output "ops_host_private_ip" {
  description = "Private VPC IPv4 address of ops-host (used by Ansible and allowed by NRPE on app-host)"
  value       = aws_instance.ops_host.private_ip
}
