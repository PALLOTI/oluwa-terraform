variable "file_path" {
  description = "Path to the file containing the configuration"
  type        = string
  default     = "~/.ssh/myproject-key.pub"
}

variable "instance_type" {
  description = "The type of instance to launch"
  type        = string
  default     = "t2.micro"
}

variable "private_subnet_id" {
  description = "The ID of the private subnet for the application"
  type        = string
}

variable "ssh_key_path" {
  description = "Path to the file containing the configuration"
  type        = string
  default     = "~/.ssh/myproject-key.pub"
}

variable "public_subnet_id" {
  description = "Primary public subnet ID"
  type        = string
}

variable "public2_subnet_id" {
  description = "Secondary public subnet ID in a second AZ"
  type        = string
}

variable "vpc_id" {
  description = "Target VPC ID"
  type        = string
}

variable "alb_sg_id" {
  description = "Security group ID for the ALB"
  type        = string
}

variable "instance_sg_id" {
  description = "Security group ID for the EC2 instance"
  type        = string
}

variable "db_sg_id" {
  description = "Security group ID for the database"
  type        = string
}

variable "instance_id" {
  description = "EC2 instance ID for target group attachment"
  type        = string
}