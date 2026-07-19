resource "azurerm_resource_group" "core" {
  name     = "rg-${local.name_prefix}-core"
  location = var.location
  tags     = local.common_tags
}

module "monitoring" {
  source = "./modules/monitoring"

  name_prefix         = local.name_prefix
  resource_group_name = azurerm_resource_group.core.name
  location            = var.location
  retention_days      = var.log_retention_days
  tags                = local.common_tags
}

module "network" {
  source = "./modules/network"

  name_prefix                = local.name_prefix
  resource_group_name        = azurerm_resource_group.core.name
  location                   = var.location
  address_space              = var.vnet_address_space
  subnets                    = var.subnets
  allowed_admin_ips          = var.allowed_admin_ips
  log_analytics_workspace_id = module.monitoring.workspace_id
  tags                       = local.common_tags
}

module "security" {
  source = "./modules/security"

  name_prefix         = local.name_prefix
  resource_group_name = azurerm_resource_group.core.name
  location            = var.location
  allowed_ips         = var.allowed_admin_ips
  subnet_ids          = [module.network.subnet_ids["app"]]
  tags                = local.common_tags
}

module "governance" {
  source = "./modules/governance"

  name_prefix   = local.name_prefix
  required_tags = var.required_tags
}
