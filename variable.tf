variable "instance_type" {
  description = "The type of instance to use for the EC2 instance"
  type        = string
  default     = "t2.micro"
}

variable "db_username" {
  description = "The username for the RDS instance"
  type        = string
  default     = "palloti"
}

variable "db_password" {
  description = "The password for the RDS instance"
  type        = string
  default     = "palloti123"
}

variable "ssh_key_path" {
  description = "Path to the file containing the configuration"
  type        = string
  default     = "~/.ssh/myproject-key.pub"
}

variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = "us-east-1"
}