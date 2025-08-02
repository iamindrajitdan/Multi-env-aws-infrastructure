# S3 bucket for object storage (note: bucket names must be globally unique)
resource "aws_s3_bucket" "my_bucket" {
  bucket = "${var.env}-tf-bucket-${random_id.bucket_suffix.hex}"

  tags = {
    Name        = "${var.env}-tf-bucket"
    Environment = var.env
  }
}

# Random suffix to ensure bucket name uniqueness
resource "random_id" "bucket_suffix" {
  byte_length = 4
}
