data "azurerm_subscription" "current" {}

# One policy assignment per required tag, using the built-in
# "Require a tag on resource groups" definition.
# Built-in definition ID: 96670d01-0a4d-4649-9c89-2d3abc0a5025
resource "azurerm_subscription_policy_assignment" "require_tag_on_rg" {
  for_each = toset(var.required_tags)

  name                 = "require-tag-${each.value}"
  display_name         = "Require tag '${each.value}' on resource groups (${var.name_prefix})"
  subscription_id      = data.azurerm_subscription.current.id
  policy_definition_id = "/providers/Microsoft.Authorization/policyDefinitions/96670d01-0a4d-4649-9c89-2d3abc0a5025"

  parameters = jsonencode({
    tagName = { value = each.value }
  })
}
