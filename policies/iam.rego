package terraform.security
import rego.v1

deny[msg] if {
  some resource in input.resource_changes
  resource.type == "aws_iam_role_policy"
  resource.change.after != null
  resource.change.after.policy != null
  policy := json.unmarshal(resource.change.after.policy)
  some statement in policy.Statement
  some action in statement.Action
  action == "*"
  msg := "IAM policy should not contain wildcard '*' permissions"
}

deny[msg] if {
  some resource in input.resource_changes
  resource.type == "aws_iam_role_policy"
  resource.change.after != null
  resource.change.after.policy != null
  policy := json.unmarshal(resource.change.after.policy)
  some statement in policy.Statement
  some action in statement.Action
  endswith(action, ":*")
  msg := "IAM policy should not contain service-level wildcard ':*' permissions"
}
