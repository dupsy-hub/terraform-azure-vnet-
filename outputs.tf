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

output "subnet_names" {
  description = "List of all subnet names"
  value       = keys(azurerm_subnet.subnets)
}

# output "subnet_cidrs" {
#   description = "Map of subnet names to their CIDRs"
#   value       = {
#     for name, subnet in azurerm_subnet.subnets :
#     name => subnet.address_prefixes[0]
#   }
# }

output "subnet_cidrs_by_tier" {
  value = {
    for name, subnet in local.subnet_map :
    regex("^([a-zA-Z0-9]+)-subnet-\\d+", name)[0] => subnet.cidr...
  }
}


output "subnet_ids" {
  description = "Map of subnet names to their resource IDs"
  value       = {
    for name, subnet in azurerm_subnet.subnets :
    name => subnet.id
  }
}

output "subnet_zones" {
  description = "Map of subnet names to their availability zones"
  value       = {
    for name, config in local.subnet_map :
    name => config.zone
  }
}

output "vnet_cidr" {
  value = azurerm_virtual_network.vnet.address_space[0]
}
