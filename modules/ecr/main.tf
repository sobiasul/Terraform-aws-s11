resource "aws_ecr_repository" "repo" {
  name = "${var.environment}-s11-ecr"
}