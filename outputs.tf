output "resource_group_name" {
  value = var.use_existing_rg ? data.azurerm_resource_group.existing[0].name : azurerm_resource_group.new[0].name
}

output "location" {
  value = var.use_existing_rg ? data.azurerm_resource_group.existing[0].location : azurerm_resource_group.new[0].location
}

output "vnet_id" {
  description = "The ID of the Virtual Network."
  value       = azurerm_virtual_network.vnet.id
}

output "vnet_name" {
  description = "The name of the Virtual Network."
  value       = azurerm_virtual_network.vnet.name
}

output "public_subnets" {
  description = "Map of public subnet names to their IDs and CIDRs"
  value = {
    for key, subnet in azurerm_subnet.public_subnets :
    key => {
      id   = subnet.id
      cidr = subnet.address_prefixes[0]
    }
  }
}

output "private_subnets" {
  description = "Map of private subnet names to their IDs, CIDRs, and zone"
  value = {
    for key, subnet in azurerm_subnet.private_subnets :
    key => {
      id   = subnet.id
      cidr = subnet.address_prefixes[0]
      zone = local.private_subnet_map[key].zone
    }
  }
}

output "app_gateway_subnets" {
  description = "Map of App Gateway subnet names to their IDs and CIDRs"
  value = {
    for key, subnet in azurerm_subnet.app_gateway_subnets :
    key => {
      id   = subnet.id
      cidr = subnet.address_prefixes[0]
    }
  }
}

