variable "project_name" {
  description = "The name of the project"
  type        = string
  default     = "my-project"
}

variable "vpc_cidr_block" {
  description = "The CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zone" {
  description = "The availability zone for the subnet"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "rt_cidr" {
  type    = string
  default = "0.0.0.0/0"
}
