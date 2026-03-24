# VPC outputs
output "vpc_id" {
  value       = module.vpc.vpc_id
  description = "VPC ID created by the VPC module"
}

output "public_subnet_id" {
  value       = module.vpc.public_subnet_id
  description = "Public subnet ID created by the VPC module"
}

output "private_subnet_id" {
  value       = module.vpc.private_subnet_ids[0]
  description = "First private subnet ID created by the VPC module"
}

# Bastion
output "bastion_id" {
  value       = module.bastion.instance_id
  description = "Bastion host instance ID"
}

# EC2
output "ec2_id" {
  value       = module.ec2.instance_id
  description = "Root EC2 instance ID"
}

# RDS
output "rds_endpoint" {
  value       = module.rds.endpoint
  description = "RDS endpoint"
}

# S3
output "s3_bucket" {
  value       = module.s3.bucket_name
  description = "S3 bucket name"
}

# ECR
output "ecr_url" {
  value       = module.ecr.repository_url
  description = "ECR repository URL"
}