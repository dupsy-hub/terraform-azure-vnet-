
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.30" # Ensure a compatible version for NSG features
    }
  }
}

resource "azurerm_network_security_group" "this" {
  for_each = var.nsgs

  name                = "${each.key}-nsg-${var.environment}"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags

  dynamic "security_rule" {
    for_each = flatten([
      for rule in each.value.rules : (
        can(rule.source_address_prefixes) ?
        [for cidr in rule.source_address_prefixes : merge(rule, {
          name                  = substr("${rule.name}-${replace(cidr, "/", "-")}", 0, 80)
          source_address_prefix = cidr
        })]
        :
        [rule]
      )
    ])
    content {
      name                       = security_rule.value.name
      priority                   = security_rule.value.priority
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = security_rule.value.protocol
      source_port_range          = security_rule.value.source_port_range
      destination_port_range     = security_rule.value.destination_port_range
      source_address_prefix      = security_rule.value.source_address_prefix
      destination_address_prefix = security_rule.value.destination_address_prefix
    }
  }
}
