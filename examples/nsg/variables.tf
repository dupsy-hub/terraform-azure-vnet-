variable "resource_group_name" {
  description = "The name of the existing Azure Resource Group where the NSGs will be deployed."
  type        = string
}

variable "environment" {
  description = "The environment name (e.g., 'dev', 'prod') to prefix NSG names."
  type        = string
}

variable "location" {
  description = "The Azure region where the resources will be deployed."
  type        = string
}

variable "source_cidrs_by_tier" {
  description = "Map of subnet CIDRs grouped by tier (e.g. web, api, data)"
  type        = map(list(string))
}


variable "nsgs" {
  description = "Map of NSGs with their rule sets"
  type = map(object({
    rules = list(object({
      name                       = string
      priority                   = number
      protocol                   = string
      source_port_range          = string
      destination_port_range     = string
      source_address_prefix      = string
      destination_address_prefix = string
    }))
  }))
}


variable "tags" {
  description = "A map of tags to assign to the resources."
  type        = map(string)
  default     = {}
}
