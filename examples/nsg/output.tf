# To use the security id for your module
# e.g, for web id use this "module.nsg.nsg_id["web"]""
output "nsg_ids" {
  value = {
    for k, nsg in azurerm_network_security_group.this :
    k => nsg.id
  }
}
# To use the security group name for your module
# e.f, for data name use this "module.nsg.nsg_names["data"]""
output "nsg_names" {
  value = {
    for k, nsg in azurerm_network_security_group.this :
    k => nsg.name
  }
}

