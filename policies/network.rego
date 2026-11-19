package terraform.security
import rego.v1

deny[msg] if {
  some resource in input.resource_changes
  resource.type == "aws_security_group"
  resource.change.after != null
  some ingress in resource.change.after.ingress
  ingress.from_port == 22
  ingress.to_port == 22
  some cidr in ingress.cidr_blocks
  cidr == "0.0.0.0/0"
  msg := "Public SSH access (0.0.0.0/0) is not allowed"
}

deny[msg] if {
    some resource in input.resource_changes
    resource.type == "aws_security_group"
    resource.change.after != null
    some ingress in resource.change.after.ingress
    some cidr in ingress.cidr_blocks
    cidr == "0.0.0.0/0"
    not ingress.from_port == 80
    not ingress.to_port == 80
    msg := "Public ingress is not allowed"
}
