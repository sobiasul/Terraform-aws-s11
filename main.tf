# -----------------------------
# AWS Provider
# -----------------------------
provider "aws" {
  region = var.region
}

# -----------------------------
# VPC Module
# -----------------------------
module "vpc" {
  source      = "./modules/vpc"
  vpc_cidr    = var.vpc_cidr
  environment = var.environment
  ami_id        = var.ami           # Needed for NAT instance
  instance_type = var.instance_type # Needed for NAT instance
  key_name      = var.key_name      # Needed for NAT instance
}

# -----------------------------
# Bastion Module
# -----------------------------
module "bastion" {
  source        = "./modules/bastion"
  environment   = var.environment
  ami_id        = var.ami           # Matches module variable
  instance_type = var.bastion_instance_type
  key_name      = var.key_name
  subnet_id     = module.vpc.public_subnet_id
  vpc_id        = module.vpc.vpc_id
  allowed_ssh_ip = var.allowed_ssh_ip
}

# -----------------------------
# EC2 Module
# -----------------------------
module "ec2" {
  source        = "./modules/ec2"
  environment   = var.environment
  ami_id        = var.ami           # Matches module variable
  instance_type = var.instance_type
  key_name      = var.key_name
  subnet_id     = module.vpc.private_subnet_ids[0]
  vpc_id        = module.vpc.vpc_id
  bastion_sg_id = module.bastion.bastion_sg_id
}

# -----------------------------
# RDS Module
# -----------------------------
module "rds" {
  source      = "./modules/rds"
  environment = var.environment
  db_username = var.db_username
  db_password = var.db_password
  subnet_ids  = module.vpc.private_subnet_ids
  vpc_id      = module.vpc.vpc_id
}

# -----------------------------
# S3 Module
# -----------------------------
module "s3" {
  source      = "./modules/s3"
  environment = var.environment
}

# -----------------------------
# ECR Module
# -----------------------------
module "ecr" {
  source      = "./modules/ecr"
  environment = var.environment
}

# -----------------------------
# IAM Module
# -----------------------------
module "iam" {
  source      = "./modules/iam"
  environment = var.environment
}