variable "alb_SG_name" {
  description = "Name of the security group for the ALB"
  type        = string
  default     = "myproject-alb-sg"
}

variable "instance_SG_name" {
  description = "Name of the security group for the EC2 instance"
  type        = string
  default     = "myproject-instance-sg"
}

variable "db_SG_name" {
  description = "Name of the security group for the RDS instance"
  type        = string
  default     = "myproject-db-sg"
}

variable "vpc_id" {
  type        = string
  description = "The ID of the VPC where the security groups will be created"
  default     = "aws_vpc.main.id" # Replace with your actual VPC ID or a variable reference
}