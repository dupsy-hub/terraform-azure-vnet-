variable "resource_group_name" {
  type = string
}

variable "location" {
  description = "Default location for modules not using the new location map"
  type        = string
}

variable "environment" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}

# variable "nat_gateway_availability_zones" {
#   type    = list(string)
#   default = null
# }

# variable "nat_gateway_name" {
#   type = string
# }

# VNet
variable "vnet_address_cidr" {
  type = string
}

variable "use_existing_rg" {
  description = "Check for existing resource group"
  type        = bool
}

variable "nat_gateway_availability_zones" {
  type    = list(string)
  default = null
}