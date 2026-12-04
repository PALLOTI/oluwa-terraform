provider "aws" {
  region = var.aws_region
}

module "compute" {
  source = "./modules/compute"

  public_subnet_id  = module.networking.public_subnet_id
  public2_subnet_id = module.networking.public2_subnet_id
  vpc_id            = module.networking.vpc_id
  alb_sg_id         = module.security.alb_sg_id
  instance_sg_id    = module.security.instance_sg_id
  db_sg_id          = module.security.db_sg_id
  private_subnet_id = module.networking.private_subnet_id
  #private2_subnet_id = module.networking.private2_subnet_id
  instance_id = aws_instance.app.id

}
module "networking" {
  source = "./modules/networking" # or "./modules/network" if that folder exists
}

module "security" {
  source = "./modules/security"
  vpc_id = module.networking.vpc_id
}

module "database" {
  source                = "./modules/database"
  db_username           = var.db_username
  db_password           = var.db_password
  vpc_id                = module.networking.vpc_id
  db_subnet_group_name  = var.db_subnet_group_name
  db_subnet_ids         = [module.networking.db_private_subnet_id, module.networking.db_private2_subnet_id]
  db_parameter_group_name = var.db_parameter_group_name
  db_security_group_ids = [module.security.db_sg_id]
}


resource "aws_lb" "app" {
  name               = "myproject-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [module.security.aws_security_group.alb_id]
  subnets            = [module.networking.public_subnet_id, module.networking.public2_subnet_id]


  tags = {
    Name = "myproject-alb"
  }
}

resource "aws_instance" "app" {
  ami             = data.aws_ami.ubuntu.id
  instance_type   = var.instance_type
  subnet_id       = module.networking.aws_private_subnet_id
  key_name        = aws_key_pair.myproject.key_name
  security_groups = [module.security.instance_sg_id]
  # ... other instance configurations
}

resource "aws_db_instance" "app" {
  allocated_storage      = 20
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"
  db_name                = "myprojectdb"
  username               = var.db_username
  password               = var.db_password
  parameter_group_name   = "default.mysql8.0"
  skip_final_snapshot    = true
  vpc_security_group_ids = [module.security.db_sg_id]
  db_subnet_group_name   = module.networking.db_subnet_group_name
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_key_pair" "myproject" {
  key_name   = "myproject"
  public_key = file("~/.ssh/id_rsa.pub") # path to your public key
}

resource "aws_lb" "app" {
  # ...
  security_groups = [module.security.alb_sg_id]
}

resource "aws_instance" "app" {
  # ...
  subnet_id = module.networking.private_subnet_id
}

