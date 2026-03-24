# Terraform AWS S11 Project

This Terraform project provisions a complete AWS environment with **multi-environment support** (`dev`, `staging`, `prod`).  

It includes:

- VPC with **public and private subnets**
- **EC2 instances** in private subnets
- **Bastion host** in public subnet for secure SSH access
- **RDS database**
- **S3 bucket** for Terraform remote state
- **ECR repository** for Docker images
- **IAM roles and policies**
- Remote backend using **S3 + DynamoDB locking**  

---

## Architecture Diagram

```text
Internet
   │
   ▼
Bastion Host (Public Subnet)
   │
   ▼
Private EC2 Instances
   │
   ▼
RDS Database
   │
   ▼
Application & Data
terraform-aws-s11/
│
├── modules/
│   ├── vpc/
│   ├── ec2/
│   ├── bastion/
│   ├── s3/
│   ├── rds/
│   ├── ecr/
│   └── iam/
│
├── environments/
│   ├── dev.tfvars.example
│   ├── staging.tfvars.example
│   └── prod.tfvars.example
│
├── main.tf
├── variables.tf
├── outputs.tf
├── provider.tf
├── backend.tf
├── README.md
└── .gitignore