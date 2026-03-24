output "vpc_id" {
  value       = aws_vpc.main.id
  description = "VPC ID created by the module"
}

output "public_subnet_id" {
  value       = aws_subnet.public.id
  description = "Public subnet ID"
}

output "private_subnet_ids" {
  value       = [aws_subnet.private_1.id, aws_subnet.private_2.id]
  description = "Private subnet IDs for RDS or private instances"
}