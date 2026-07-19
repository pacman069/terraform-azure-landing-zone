output "resource_group_name" {
  description = "Name of the core resource group."
  value       = azurerm_resource_group.core.name
}

output "vnet_id" {
  description = "Resource ID of the virtual network."
  value       = module.network.vnet_id
}

output "subnet_ids" {
  description = "Map of subnet logical names to their resource IDs."
  value       = module.network.subnet_ids
}

output "key_vault_uri" {
  description = "URI of the central Key Vault."
  value       = module.security.key_vault_uri
}

output "log_analytics_workspace_id" {
  description = "Resource ID of the Log Analytics workspace."
  value       = module.monitoring.workspace_id
}
