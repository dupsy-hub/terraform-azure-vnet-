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

module "nsg" {
  source = "../nsg"


  resource_group_name = module.vnet_example.resource_group_name
  location            = module.vnet_example.location
  environment         = var.environment
  tags                = var.tags
  source_cidrs_by_tier      = module.vnet_example.subnet_cidrs_by_tier


  nsgs = {
  web = {
    rules = [
      {
        name                       = "Allow-HTTP"
        priority                   = 100
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "Internet"
        destination_address_prefix = "*"
      },
      {
        name                       = "Allow-HTTPS"
        priority                   = 110
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "443"
        source_address_prefix      = "Internet"
        destination_address_prefix = "*"
      },
      {
        name                       = "Allow-SSH-from-Management"
        priority                   = 120
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = module.vnet_example.vnet_cidr
        destination_address_prefix = "*"
      }
    ]
  }

api = {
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

data = {
      rules = [
        for cidr in module.vnet_example.subnet_cidrs_by_tier["api"] : {
          name                       = substr("Allow-API-from-api-${replace(cidr, "/", "-")}", 0, 80)
          priority                   = 100 + index(module.vnet_example.subnet_cidrs_by_tier["api"], cidr)
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "5432"
          source_address_prefix      = cidr
          destination_address_prefix = "*"
        }
      ]
    }
}


}