locals {
  # Replace placeholders in NSGs from tfvars
  nsgs_with_cidr_from_tfvars = {
    for tier, cfg in var.nsgs :
    tier => {
      rules = [
        for rule in cfg.rules :
        rule.source_address_prefix == "vnet_cidr"
        ? merge(rule, { source_address_prefix = module.vnet_example.vnet_cidr })
        : rule
      ]
    }
  }

  # API NSG rules (generated from Web subnets)
  api_nsg = {
    rules = [
      for cidr in module.vnet_example.subnet_cidrs_by_tier["web"] : {
        name                       = substr("Allow-API-from-Web-${replace(cidr, "/", "-")}", 0, 80)
        priority                   = 100 + index(module.vnet_example.subnet_cidrs_by_tier["web"], cidr)
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "8080"
        source_address_prefix      = cidr
        destination_address_prefix = "*"
      }
    ]
  }

  # Data NSG rules (generated from API subnets)
  data_nsg = {
    rules = [
      for cidr in module.vnet_example.subnet_cidrs_by_tier["api"] : {
        name                       = substr("Allow-DB-from-API-${replace(cidr, "/", "-")}", 0, 80)
        priority                   = 100 + index(module.vnet_example.subnet_cidrs_by_tier["api"], cidr)
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "5432"
        source_address_prefix      = cidr
        destination_address_prefix = "*"
      }
    ]
  }

  # Merge tfvars config with generated NSGs
  final_nsgs = merge(
    local.nsgs_with_cidr_from_tfvars,
    { api  = local.api_nsg },
    { data = local.data_nsg }
  )
}
