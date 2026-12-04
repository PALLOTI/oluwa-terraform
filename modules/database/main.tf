resource "aws_db_instance" "mydb" {
  allocated_storage      = var.db_allocated_storage
  engine                 = var.db_engine
  engine_version         = var.db_engine_version
  instance_class         = var.db_instance_class
  db_name                = var.db_name
  username               = var.db_username
  password               = var.db_password
  parameter_group_name   = var.db_parameter_group_name
  skip_final_snapshot    = true
  db_subnet_group_name   = aws_db_subnet_group.db.name
  vpc_security_group_ids = var.db_security_group_ids


  tags = {
    Name = "myproject-db"
  }
}

resource "aws_db_subnet_group" "db" {
  name       = "myproject-db-subnet-group"
  subnet_ids = [aws_subnet.db_private.id, aws_subnet.db_private2.id]

  tags = {
    Name = "myproject-db-subnet-group"
  }
}

# modules/database/main.tf
resource "aws_subnet" "db_private" {
  vpc_id            = var.vpc_id
  cidr_block        = "10.0.5.0/24"
  availability_zone = "us-east-1a"
}

resource "aws_subnet" "db_private2" {
  vpc_id            = var.vpc_id
  cidr_block        = "10.0.6.0/24"
  availability_zone = "us-east-1b"
}

resource "aws_route_table_association" "db_private" {
  subnet_id      = aws_subnet.db_private.id
  route_table_id = aws_route_table.private.id
}

resource "aws_route_table_association" "db_private2" {
  subnet_id      = aws_subnet.db_private2.id
  route_table_id = aws_route_table.private.id
}

resource "aws_db_subnet_group" "db" {
  name       = "myproject-db-subnet-group"
  subnet_ids = [aws_subnet.db_private.id, aws_subnet.db_private2.id]
}

resource "aws_parameter_group" "db" {
  name        = var.db_parameter_group_name
  family      = "mysql8.0"
  description = "MySQL 8.0 parameter group for myproject"

  parameter {
    name  = "max_connections"
    value = "100"
  }
}