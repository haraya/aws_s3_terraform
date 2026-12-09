# In this file we define the code for creating our bucket in S3

# We define the resource that terraform goes to create and manage
resource "aws_s3_bucket" "this" {
    # Define the arguments, bucket name
    bucket_prefix = "${var.project_name}-${var.environment}"
}

# Blocking all public access
resource "aws_s3_bucket_public_access_block" "this" {
    bucket = aws_s3_bucket.this.id

    block_public_acls = true
    block_public_policy = true
    ignore_public_acls = true
    restrict_public_buckets = true
}

# Bucket versioning
resource "aws_s3_bucket_versioning" "this" {
    bucket = aws_s3_bucket.this.id
    versioning_configuration {
      status = "Enabled"
    }
}