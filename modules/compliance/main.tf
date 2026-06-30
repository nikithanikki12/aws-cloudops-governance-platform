resource "aws_s3_bucket" "cloudtrail_logs" {

  bucket = "${var.project_name}-${var.environment}-cloudtrail-logs"

  tags = {
    Name        = "${var.project_name}-cloudtrail-logs"
    Environment = var.environment
    Owner       = var.owner
    CreatedBy   = "Terraform"
    Compliance  = "Approved"
  }
}
resource "aws_s3_bucket_versioning" "cloudtrail_versioning" {

  bucket = aws_s3_bucket.cloudtrail_logs.id

  versioning_configuration {
    status = "Enabled"
  }
}
resource "aws_s3_bucket_server_side_encryption_configuration" "cloudtrail_encryption" {

  bucket = aws_s3_bucket.cloudtrail_logs.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
resource "aws_s3_bucket_policy" "cloudtrail_policy" {

  bucket = aws_s3_bucket.cloudtrail_logs.id

  policy = jsonencode({

    Version = "2012-10-17"

    Statement = [

      {
        Sid = "AWSCloudTrailAclCheck"

        Effect = "Allow"

        Principal = {
          Service = "cloudtrail.amazonaws.com"
        }

        Action = "s3:GetBucketAcl"

        Resource = aws_s3_bucket.cloudtrail_logs.arn
      },

      {
        Sid = "AWSCloudTrailWrite"

        Effect = "Allow"

        Principal = {
          Service = "cloudtrail.amazonaws.com"
        }

        Action = "s3:PutObject"

        Resource = "${aws_s3_bucket.cloudtrail_logs.arn}/AWSLogs/*"

        Condition = {

          StringEquals = {

            "s3:x-amz-acl" = "bucket-owner-full-control"

          }

        }

      }

    ]

  })

}
resource "aws_cloudtrail" "main" {

  name = "${var.project_name}-trail"

  s3_bucket_name = aws_s3_bucket.cloudtrail_logs.bucket

  include_global_service_events = true

  is_multi_region_trail = true

  enable_logging = true

  depends_on = [
    aws_s3_bucket_policy.cloudtrail_policy
  ]

  tags = {

    Name = "${var.project_name}-trail"

    Environment = var.environment

    Owner = var.owner

    CreatedBy = "Terraform"

  }

}