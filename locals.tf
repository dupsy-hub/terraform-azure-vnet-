locals {
  public_subnet_cidrs = [
    for i in range(length(var.public_subnet_names)) :
    cidrsubnet(var.vnet_address_space, 4, i)
  ]

  private_subnet_names       = [for s in var.private_subnets_config : s.name]
  private_subnet_cidrs       = [for i in range(length(local.private_subnet_names)) : cidrsubnet(var.vnet_address_space, 4, i + length(var.public_subnet_names))]
  private_subnet_map         = {
    for idx, subnet in var.private_subnets_config :
    subnet.name => {
      zone = subnet.zone
      cidr = cidrsubnet(var.vnet_address_space, 4, idx + length(var.public_subnet_names))
    }
  }


  app_gateway_subnet_cidrs = [
    for i in range(length(var.app_gateway_subnet_names)) :
    cidrsubnet(var.vnet_address_space, 4, i + length(var.public_subnet_names) + length(local.private_subnet_names))
  ]

  final_rg_name     = var.use_existing_rg ? data.azurerm_resource_group.existing[0].name : azurerm_resource_group.new[0].name
  final_rg_location = var.use_existing_rg ? data.azurerm_resource_group.existing[0].location : azurerm_resource_group.new[0].location

}
