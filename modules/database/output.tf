output "db_endpoint" {
  value = aws_db_instance.mydb.endpoint
}

output "db_instance_id" {
  value = aws_db_instance.mydb.id
}

output "db_name" {
  value = aws_db_instance.mydb.db_name
}

output "db_subnet_group_name" {
  value = aws_db_subnet_group.db.name
}

output "db_subnet_group_id" {
  value = [aws_subnet.db_private.id, aws_subnet.db_private2.id]
}

output "db_security_group_ids" {
  value = var.db_security_group_ids
}

output "parameter_group_name" {
  value = var.db_parameter_group_name
}