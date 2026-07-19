variable "name_prefix" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "allowed_ips" {
  description = "CIDRs allowed through the Key Vault firewall."
  type        = list(string)
  default     = []
}

variable "subnet_ids" {
  description = "Subnets allowed via service endpoint."
  type        = list(string)
  default     = []
}

variable "tags" {
  type    = map(string)
  default = {}
}
