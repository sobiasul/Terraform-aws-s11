variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for NAT instance"
  type        = string
}

variable "instance_type" {
  description = "NAT instance type"
  type        = string
}

variable "key_name" {
  description = "SSH key for NAT instance"
  type        = string
}