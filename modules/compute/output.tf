output "aws_instance_id" {
  value = aws_instance.app.id
}

output "aws_lb_dns_name" {
  value = aws_lb.app.dns_name
}

output "lb_arn" {
  value = aws_lb.app.arn
}

output "aws_lb_dns_endpoint" {
  value = aws_lb.app.dns_name
}

output "file_path" {
  value = var.file_path
}

output "ssh_key_path" {
  value = var.ssh_key_path
}

output "instance_type" {
  value = var.instance_type
}

