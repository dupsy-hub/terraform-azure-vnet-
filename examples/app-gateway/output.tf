output "app_gateway_id" {
  value = azurerm_application_gateway.appgw.id
  description = "app gateway id"
}

output "public_ip" {
  value = azurerm_public_ip.appgw_pip.ip_address
}


output "vmss_backend_pool_id" {
  description = "Backend pool ID for VMSS registration"
  value = [
    for pool in azurerm_application_gateway.appgw.backend_address_pool : pool.id
    if pool.name == "vmss-backend"
  ][0]
}
