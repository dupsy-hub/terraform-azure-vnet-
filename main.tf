terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.75.0" # Use a compatible version
    }
  }
}

# Resource: Azure Resource Group

# Lookup existing RG (only used if use_existing_rg is true)
data "azurerm_resource_group" "existing" {
  count = var.use_existing_rg ? 1 : 0
  name  = var.resource_group_name
}

# Create RG if not using existing
resource "azurerm_resource_group" "new" {
  count    = var.use_existing_rg ? 0 : 1
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}


# Resource: Azure Virtual Network (VNet)
resource "azurerm_virtual_network" "vnet" {
  name                = var.vnet_name
  resource_group_name = local.final_rg_name
  location            = local.final_rg_location
  address_space       = [var.vnet_address_space]

  tags = var.tags
}

resource "azurerm_subnet" "subnets" {
  for_each = local.subnet_map

  name                 = each.key
  resource_group_name  = local.final_rg_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = [each.value.cidr]
}

# resource "azurerm_subnet_nat_gateway_association" "nat_assoc" {
#   for_each = {
#     for name, config in local.subnet_map :
#     name => config
#     if contains(split("-", name), "gateway")
#   }

#   subnet_id      = azurerm_subnet.subnets[each.key].id
#     nat_gateway_id = (
#     contains(keys(var.nat_gateway_ids_by_zone), each.value.zone)
#     ? var.nat_gateway_ids_by_zone[each.value.zone]
#     : values(var.nat_gateway_ids_by_zone)[0]
#   )
# }

resource "azurerm_subnet_network_security_group_association" "nsg_assoc" {
  for_each = {
    for name, config in local.subnet_map :
    name => config
    if contains(split("-", name), "web") || 
       contains(split("-", name), "api") || 
       contains(split("-", name), "data") || 
       contains(split("-", name), "gateway")
  }

  subnet_id = azurerm_subnet.subnets[each.key].id

network_security_group_id = (
  contains(split("-", each.key), "web") ? var.nsg_ids["web"] :
  contains(split("-", each.key), "api") && !contains(split("-", each.key), "gateway") ? var.nsg_ids["api"] :
  contains(split("-", each.key), "data") && !contains(split("-", each.key), "gateway") ? var.nsg_ids["data"] :
  contains(split("-", each.key), "gateway") ? var.nsg_ids["api"] : null
)
}

