variable "name_prefix" {
  description = "Naming prefix (<project>-<environment>)."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group to deploy into."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "address_space" {
  description = "VNet address space."
  type        = list(string)
}

variable "subnets" {
  description = "Subnets keyed by logical name."
  type = map(object({
    address_prefixes  = list(string)
    service_endpoints = optional(list(string), [])
  }))
}

variable "allowed_admin_ips" {
  description = "CIDRs allowed for RDP/SSH. Empty = no admin rule."
  type        = list(string)
  default     = []
}

variable "log_analytics_workspace_id" {
  description = "Workspace for NSG flow/diagnostic logs."
  type        = string
}

variable "tags" {
  type    = map(string)
  default = {}
}
