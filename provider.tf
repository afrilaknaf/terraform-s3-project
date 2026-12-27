
resource "random_id" "suffix" {
  byte_length = 4
}

resource "aws_s3_bucket" "idm_bucket" {
  bucket = "idm-terraform-demo-${random_id.suffix.hex}"

  force_destroy = true

  tags = {
    Name        = "IDM-Terraform-Bucket"
    Environment = "Dev"
    ManagedBy   = "Terraform"
  }
}

resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.idm_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "encryption" {
  bucket = aws_s3_bucket.idm_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

output "bucket_name" {
  value = aws_s3_bucket.idm_bucket.bucket
}
