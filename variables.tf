variable "resource_group_name" {
  description = "The name of the Azure Resource Group to deploy resources into."
  type        = string
}

variable "location" {
  description = "The Azure region where the resources will be deployed."
  type        = string
}

variable "use_existing_rg" {
  description = "Check for exisiting resource group"
  type        = bool
  default     = true
}

variable "nat_gateway_ids_by_zone" {
  description = "The ID of the NAT Gateway to associate with the private subnet. Leave null if no NAT Gateway association is desired."
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "A map of tags to assign to the resources."
  type        = map(string)
  default     = {} # Provide a default empty map if no tags are provided.
}

variable "vnet_name" {
  description = "The name of the Virtual Network (VNet)."
  type        = string
}

variable "vnet_address_space" {
  type        = string
  description = "The VNet address space"
}

variable "nsg_ids" {
  type = map(string)
}


variable "subnet_groups" {
  type = map(object({
    count = number
    zone  = string
  }))
  default = {
    web     = { count = 2, zone = "1" }
    api     = { count = 2, zone = "3" }
    data    = { count = 2, zone = "2" }
    gateway = { count = 1, zone = "2" }
  }
}