module "vnet_example" {
  source              = "../../"

  resource_group_name = var.resource_group_name
  location            = var.location
  vnet_name           = "${var.environment}-teleios-ecommerce-vnet"
  vnet_address_space  = var.vnet_address_cidr
  use_existing_rg     = var.use_existing_rg

  # public_subnet_names      = ["public-subnet-1", "public-subnet-2"]
  # app_gateway_subnet_names = ["appgw-subnet-1", "appgw-subnet-2"]

  # private_subnets_config = [
  #   { name = "private-subnet-1", zone = "1" },
  #   { name = "private-subnet-2", zone = "2" },
  # ]


  subnet_groups = {
  web = { count = 2, zone  = "1" }
  api = { count = 1, zone  = "3" }
  data = { count = 1, zone  = "2" }
  gateway = { count = 4, zone  = "2" }
}


  nat_gateway_ids_by_zone = module.nat-gateway.nat_gateway_ids_by_zone
  tags = var.tags
}

module "nat-gateway" {
  source  = "../nat-gateway"

  name                    = "test_nat_gateway"
  resource_group_name     = module.vnet_example.resource_group_name
  location                = module.vnet_example.location
  idle_timeout_in_minutes = 10
  nat_gateway_count       = 2
  availability_zones      = var.nat_gateway_availability_zones
  tags                    = var.tags

}