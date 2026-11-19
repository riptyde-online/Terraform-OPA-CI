package terraform.security

import rego.v1

deny[msg] if {
  some resource in input.resource_changes
  resource.type == "aws_instance"
  resource.change.after != null
  resource.change.after.tags == null
  msg := "EC2 instances missing tag block, must contain a Name tag"
}

deny[msg] if {
  some resource in input.resource_changes
  resource.type == "aws_instance"
  resource.change.after != null
  tags := resource.change.after.tags
  tags != null
  not tags.Name
  msg := "EC2 instances must have a Name tag"
}
