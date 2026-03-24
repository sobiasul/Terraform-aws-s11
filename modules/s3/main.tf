resource "random_id" "s3_suffix" {
  byte_length = 4
}

resource "aws_s3_bucket" "bucket" {
  bucket = "${var.environment}-s11-bucket-${random_id.s3_suffix.hex}"
  tags = { Name = "${var.environment}-s3" }
}
