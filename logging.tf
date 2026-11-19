#S3 for logs 
resource "aws_s3_bucket" "flow_logs_bucket" {
  bucket = var.bucket_name
  tags = {
    Name = "flow-logs-bucket"
  }
}

#ACL ownership to S3
resource "aws_s3_bucket_ownership_controls" "flow_logs_ownership" {
  bucket = aws_s3_bucket.flow_logs_bucket.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

#ACL
resource "aws_s3_bucket_acl" "flow_logs_acl" {
  depends_on = [aws_s3_bucket_ownership_controls.flow_logs_ownership]
  bucket     = aws_s3_bucket.flow_logs_bucket.id
  acl        = "public-read" #set to private
}

# CloudWatch Log Group
resource "aws_cloudwatch_log_group" "app_logs" {
  name              = "/webexample/app"
  retention_in_days = 7 #can be changed to suit company environment
}

resource "aws_flow_log" "vpc_flow_logs" {
  iam_role_arn    = aws_iam_role.flow_logs_role.arn
  log_destination      = aws_s3_bucket.flow_logs_bucket.arn
  log_destination_type = "s3"
  traffic_type    = "ALL"
  vpc_id          = aws_vpc.main_vpc.id
}

