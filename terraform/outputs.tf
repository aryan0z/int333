output "instance_id" {
  description = "EC2 instance ID."
  value       = aws_instance.lab.id
}

output "public_ip" {
  description = "Public IPv4 address for SSH and Ansible."
  value       = aws_instance.lab.public_ip
}

output "security_group_id" {
  description = "Security group ID."
  value       = aws_security_group.lab.id
}
