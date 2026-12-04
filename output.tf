output "db_endpoint" {
  value = aws_db_instance.app.endpoint
}

output "db_instance_id" {
  value = aws_db_instance.app.id
}

output "ssh_command" {
  value = "ssh -i ${var.ssh_key_path} ubuntu@${aws_instance.app.public_ip}"
}

