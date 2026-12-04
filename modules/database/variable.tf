variable "db_allocated_storage" {
  description = "The allocated storage in gigabytes"
  type        = number
  default     = 20
}

variable "db_engine" {
  description = "The database engine to use"
  type        = string
  default     = "mysql"
}

variable "db_engine_version" {
  description = "The version of the database engine"
  type        = string
  default     = "8.0"
}

variable "db_instance_class" {
  description = "The instance class for the database"
  type        = string
  default     = "db.t3.micro"
}

variable "db_name" {
  description = "The name of the database"
  type        = string
  default     = "myprojectdb"
}

variable "db_username" {
  description = "The username for the database"
  type        = string
  default     = "palloti"
}

variable "db_password" {
  description = "The password for the database"
  type        = string
  default     = "palloti123"
}

variable "db_parameter_group_name" {
  description = "The name of the DB parameter group to associate with this instance"
  type        = string
  default     = "default.mysql8.0"
}

variable "vpc_id" {
  description = "The ID of the VPC where the database will be deployed"
  type        = string
}

variable "db_subnet_group_name" {
  description = "The name of the DB subnet group to associate with this instance"
  type        = string
}

variable "db_security_group_ids" {
  type = list(string)
}

# modules/database/variables.tf
variable "db_subnet_ids" {
  type = list(string)
}

variable "db_parameter_group_name" {
  description = "The name of the DB parameter group to associate with this instance"
  type        = string
}