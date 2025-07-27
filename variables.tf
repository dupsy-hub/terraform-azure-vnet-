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

variable "nat_gateway_id" {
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

variable "public_subnet_names" {
  type        = list(string)
  default     = []
}

variable "private_subnets_config" {
  type = list(object({
    name = string
    zone = string     # e.g. "1", "2"
  }))
}

variable "app_gateway_subnet_names" {
  type        = list(string)
  default     = []
}