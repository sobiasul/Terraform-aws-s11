resource "aws_db_subnet_group" "rds_subnet" {
  name       = "${var.environment}-rds-subnet"
  subnet_ids = var.subnet_ids   # List of private subnets passed from root module

  tags = { Name = "${var.environment}-rds-subnet" }
}

resource "aws_db_instance" "rds" {
  identifier         = "${var.environment}-rds"
  engine             = "mysql"
  instance_class     = "db.t3.micro"
  allocated_storage  = 20
  username           = var.db_username
  password           = var.db_password
  db_subnet_group_name = aws_db_subnet_group.rds_subnet.name
  publicly_accessible  = false
  skip_final_snapshot  = true

  tags = { Name = "${var.environment}-rds" }
}

output "rds_endpoint" { value = aws_db_instance.rds.endpoint }