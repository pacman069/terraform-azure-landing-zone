variable "name_prefix" {
  type = string
}

variable "required_tags" {
  description = "Tag keys that must exist on every resource group."
  type        = list(string)
}
