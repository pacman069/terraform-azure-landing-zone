output "policy_assignment_ids" {
  value = { for k, a in azurerm_subscription_policy_assignment.require_tag_on_rg : k => a.id }
}
