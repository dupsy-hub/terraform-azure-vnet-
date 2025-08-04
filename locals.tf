locals {
  # Flatten subnet definitions with name, index, group, zone
  all_subnets = flatten([
    for group, config in var.subnet_groups :
    [
      for i in range(config.count) : {
        name  = "${group}-subnet-${i + 1}"
        group = group
        index = i
        zone  = tostring((i % 3) + 1)
      }
    ]
  ])

  # Assign CIDRs dynamically
# Sorted subnet names for stable indexing
subnet_cidrs = {
  for idx, name in sort([for s in local.all_subnets : s.name]) :
  name => cidrsubnet(var.vnet_address_space, 4, idx + 1)
}



  # Map with zone and cidr
  subnet_map = {
    for subnet in local.all_subnets :
    subnet.name => {
      zone = subnet.zone
      cidr = local.subnet_cidrs[subnet.name]
    }
  }

  final_rg_name     = var.use_existing_rg ? data.azurerm_resource_group.existing[0].name : azurerm_resource_group.new[0].name
  final_rg_location = var.use_existing_rg ? data.azurerm_resource_group.existing[0].location : azurerm_resource_group.new[0].location
}

