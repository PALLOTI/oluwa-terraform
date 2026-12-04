output "vpc_id" {
  value = aws_vpc.main.id
}

output "public_subnet_id" {
  value = aws_subnet.public.id
}

output "public2_subnet_id" {
  value = aws_subnet.public2.id
}
output "private_subnet_id" {
  value = aws_subnet.private.id
}

output "private2_subnet_id" {
  value = aws_subnet.private2.id
}

output "db_private_subnet_id" {
  value = aws_subnet.db_private.id
}

output "db_private2_subnet_id" {
  value = aws_subnet.db_private2.id
}

output "db_subnet_group_name" {
  value = aws_db_subnet_group.db.name
}

# modules/networking/outputs.tf
output "private_subnet_id" {
  value = aws_subnet.private.id
}