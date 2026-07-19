variable "project" {
  description = "Short project identifier, used in resource naming."
  type        = string
  default     = "lz"

  validation {
    condition     = can(regex("^[a-z0-9]{2,8}$", var.project))
    error_message = "Project must be 2-8 lowercase alphanumeric characters."
  }
}

variable "environment" {
  description = "Deployment environment (dev, test, prod)."
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "test", "prod"], var.environment)
    error_message = "Environment must be one of: dev, test, prod."
  }
}

variable "location" {
  description = "Azure region for all resources."
  type        = string
  default     = "germanywestcentral"
}

variable "vnet_address_space" {
  description = "Address space of the virtual network."
  type        = list(string)
  default     = ["10.10.0.0/16"]
}

variable "subnets" {
  description = "Subnets to create inside the VNet, keyed by logical name."
  type = map(object({
    address_prefixes  = list(string)
    service_endpoints = optional(list(string), [])
  }))
  default = {
    app = {
      address_prefixes  = ["10.10.1.0/24"]
      service_endpoints = ["Microsoft.KeyVault", "Microsoft.Storage"]
    }
    data = {
      address_prefixes = ["10.10.2.0/24"]
    }
  }
}

variable "allowed_admin_ips" {
  description = "CIDR ranges allowed for administrative access (e.g. your office egress IP). Empty list = no admin rule is created."
  type        = list(string)
  default     = []
}

variable "log_retention_days" {
  description = "Retention for the central Log Analytics workspace."
  type        = number
  default     = 30
}

variable "required_tags" {
  description = "Tags that the governance policy enforces on every resource group."
  type        = list(string)
  default     = ["costCenter", "owner", "environment"]
}

variable "tags" {
  description = "Base tags applied to all resources."
  type        = map(string)
  default = {
    costCenter = "demo"
    owner      = "platform-team"
    managedBy  = "terraform"
  }
}
