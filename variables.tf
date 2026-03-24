variable "region" {}
variable "environment" {}
variable "vpc_cidr" {}
variable "ami" {}
variable "instance_type" {}
variable "bastion_instance_type" {}
variable "key_name" {}
variable "allowed_ssh_ip" {}
variable "db_username" {}
variable "db_password" { sensitive = true }