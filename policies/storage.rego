package terraform.security

import rego.v1

deny[msg] if {
  some resource in input.resource_changes
  resource.type == "aws_s3_bucket_acl"
  resource.change.after != null
  resource.change.after.acl == "public-read"
  msg := "S3 bucket(s) can't be public"
}

deny[msg] if {
  some resource in input.resource_changes
  resource.type == "aws_s3_bucket_acl"
  resource.change.after != null
  resource.change.after.acl == "public-read-write"
  msg := "S3 bucket(s) can't be public"
}
