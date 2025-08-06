# resource "azurerm_public_ip" "appgw_pip" {
#   name                = "teleios-appgw-prod-pip"
#   resource_group_name = var.resource_group_name
#   location            = var.location
#   allocation_method   = "Static"
#   sku                 = "Standard"
#   tags                = var.tags
# }

# resource "azurerm_application_gateway" "appgw" {
#   name                = "teleios-appgw-prod"
#   resource_group_name = var.resource_group_name
#   location            = var.location
#   tags                = var.tags

#   sku {
#     name = "WAF_v2"
#     tier = "WAF_v2"
#   }

#   waf_configuration {
#     enabled          = true
#     firewall_mode    = "Detection"
#     rule_set_type    = "OWASP"
#     rule_set_version = "3.2"
#   }

#   autoscale_configuration {
#     min_capacity = 1
#     max_capacity = 5
#   }

#   gateway_ip_configuration {
#     name      = "gateway-ip-config"
#     subnet_id = var.subnet_id
#   }

#   frontend_port {
#     name = "http-port"
#     port = 80
#   }

#   frontend_ip_configuration {
#     name                 = "frontend-ip"
#     public_ip_address_id = azurerm_public_ip.appgw_pip.id
#   }

#   backend_address_pool {
#     name  = "appservice-backend"
#     fqdns = [var.appservice_fqdn]
#   }

#   backend_address_pool {
#     name = "vmss-backend"
#   }

#   backend_http_settings {
#     name                  = "appservice-http-settings"
#     cookie_based_affinity = "Disabled"
#     port                  = 80
#     protocol              = "Http"
#     request_timeout       = 30
#   }

#   backend_http_settings {
#     name                  = "vmss-http-settings"
#     cookie_based_affinity = "Disabled"
#     port                  = 80
#     protocol              = "Http"
#     request_timeout       = 30
#   }

#   probe {
#     name                = "appservice-probe"
#     protocol            = "Http"
#     host                = var.appservice_fqdn
#     path                = "/"
#     interval            = 30
#     timeout             = 30
#     unhealthy_threshold = 3
#   }

#   probe {
#     name                = "vmss-probe"
#     protocol            = "Http"
#     host                = "localhost"
#     path                = "/api/health"
#     interval            = 30
#     timeout             = 30
#     unhealthy_threshold = 3
#   }

#   http_listener {
#     name                           = "http-listener"
#     frontend_ip_configuration_name = "frontend-ip"
#     frontend_port_name             = "http-port"
#     protocol                       = "Http"
#   }

#   request_routing_rule {
#     name               = "path-routing-rule"
#     rule_type          = "PathBasedRouting"
#     http_listener_name = "http-listener"
#     priority           = 100

#     url_path_map {
#       default_backend_address_pool_name  = "appservice-backend"
#       default_backend_http_settings_name = "appservice-http-settings"

#       path_rule {
#         name                       = "api-path"
#         paths                      = ["/api/*"]
#         backend_address_pool_name  = "vmss-backend"
#         backend_http_settings_name = "vmss-http-settings"
#       }
#     }
#   }
# }





resource "azurerm_public_ip" "appgw_pip" {
  name                = "teleios-appgw-prod-pip"
  resource_group_name = var.resource_group_name
  location            = var.location
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}

resource "azurerm_application_gateway" "appgw" {
  name                = "teleios-appgw-prod"
  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = var.tags

  sku {
    name = "WAF_v2"
    tier = "WAF_v2"
  }

  waf_configuration {
    enabled          = true
    firewall_mode    = "Detection"
    rule_set_type    = "OWASP"
    rule_set_version = "3.2"
  }

  autoscale_configuration {
    min_capacity = 1
    max_capacity = 5
  }

  gateway_ip_configuration {
    name      = "gateway-ip-config"
    subnet_id = var.subnet_id
  }

  frontend_port {
    name = "http-port"
    port = 80
  }

  frontend_ip_configuration {
    name                 = "frontend-ip"
    public_ip_address_id = azurerm_public_ip.appgw_pip.id
  }

  backend_address_pool {
    name = "vmss-backend"
  }

  backend_http_settings {
    name                  = "vmss-http-settings"
    cookie_based_affinity = "Disabled"
    port                  = 80
    protocol              = "Http"
    request_timeout       = 30
  }

  probe {
    name                = "vmss-probe"
    protocol            = "Http"
    host                = "localhost"
    path                = "/api/health"
    interval            = 30
    timeout             = 30
    unhealthy_threshold = 3
  }

  http_listener {
    name                           = "http-listener"
    frontend_ip_configuration_name = "frontend-ip"
    frontend_port_name             = "http-port"
    protocol                       = "Http"
  }

  request_routing_rule {
    name                       = "vmss-routing-rule"
    rule_type                  = "Basic"
    http_listener_name         = "http-listener"
    backend_address_pool_name  = "vmss-backend"
    backend_http_settings_name = "vmss-http-settings"
    priority                   = 100
  }
}
