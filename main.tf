terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.30" # Use a compatible version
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

locals {
  final_rg_name     = var.use_existing_rg ? data.azurerm_resource_group.existing[0].name : azurerm_resource_group.new[0].name
  final_rg_location = var.use_existing_rg ? data.azurerm_resource_group.existing[0].location : azurerm_resource_group.new[0].location
}


# Resource: Azure Virtual Network (VNet)
resource "azurerm_virtual_network" "vnet" {
  name                = var.vnet_name
  resource_group_name = local.final_rg_name
  location            = local.final_rg_location
  address_space       = [var.vnet_address_space]

  tags = var.tags
}


# Resource: Public Subnet (2)
resource "azurerm_subnet" "public_subnets" {
 
  for_each = var.public_subnets
  name                 = each.value.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  resource_group_name  = local.final_rg_name
  address_prefixes     = [each.value.cidr]
}

# Resource: Private Subnet 1
resource "azurerm_subnet" "private_subnet_1" {
  name                 = var.private_subnet_1_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  resource_group_name  = local.final_rg_name
  address_prefixes     = [var.private_subnet_1_cidr]
}

resource "azurerm_subnet" "app_gateway_subnet" {
  name                 = var.app_gateway_subnet_name
  resource_group_name  = local.final_rg_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = [var.app_gateway_subnet_cidr]
}


resource "azurerm_subnet_nat_gateway_association" "nat_associaton" {
  subnet_id      = azurerm_subnet.private_subnet_1.id
  nat_gateway_id = var.nat_gateway_id
}
