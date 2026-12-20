resource "aws_s3_bucket" "roboshop-remote-state" {
  bucket        = "${var.project_name}-${var.environment}-${data.aws_caller_identity.current.account_id}-remote-state"
  force_destroy = false

  lifecycle {
    prevent_destroy = true
  }
  tags = merge(var.common_tags, {
    Name = "${var.project_name}-${var.environment}-${data.aws_caller_identity.current.account_id}-remote-state"
  })

}
data "aws_caller_identity" "current" {}
resource "aws_s3_bucket_versioning" "roboshop-remote-state-versioning" {
  bucket = aws_s3_bucket.roboshop-remote-state.id

  versioning_configuration {
    status = "Enabled"
  }
}
resource "aws_s3_bucket_server_side_encryption_configuration" "roboshop-remote-state-encryption" {
  bucket = aws_s3_bucket.roboshop-remote-state.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
resource "aws_s3_bucket_public_access_block" "roboshop-remote-state-public-access-block" {
  bucket = aws_s3_bucket.roboshop-remote-state.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
resource "aws_s3_bucket_ownership_controls" "roboshop-remote-state-ownership-controls" {
  bucket = aws_s3_bucket.roboshop-remote-state.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}