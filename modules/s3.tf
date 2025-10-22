resource "random_id" "bucket_id" {
  byte_length = var.length
  keepers = {
    size = var.length # Terraform calculates a checksum for keepers map if any value changes then it is recreated
  }
}

resource "aws_s3_bucket" "bucket" {
  bucket = length(var.s3_bucket_name) > 0 ? var.s3_bucket_name : "${var.project_name}-${random_id.bucket_id.hex}"
}


resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_object" "upload_time" {
  bucket = aws_s3_bucket.bucket.bucket
  key    = "time.txt"
  source = local_file.time.filename

  # Explicit dependency example
  depends_on = [local_file.time]
}

output "bucket_name" {
  value = aws_s3_bucket.bucket.bucket
}