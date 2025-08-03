provider "azurerm" {
  features {} # Required for the AzureRM provider
}

terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.30"
    }
  }
}

module "vnet_example" {
  source              = "../../" # Points to the root of your module (one level up)
  resource_group_name = "terraform-vnet-teleios-rg"
  location            = "eastus"
  vnet_name           = "example-vnet"
  vnet_address_space  = "10.0.0.0/20"

 public_subnet_names      = ["public-subnet-1", "public-subnet-2"]
 app_gateway_subnet_names = ["appgw-subnet-1"]

 private_subnets_config = [
  { name = "private-subnet-1", zone = "1" },
  { name = "private-subnet-2", zone = "2" },
]


  # Nat gateway id to be adjusted to match nat_gateway_id from module
  nat_gateway_ids_by_zone = {
    "1" = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/mock-rg/providers/Microsoft.Network/natGateways/mock-nat-gateway-1"
    "2" = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/mock-rg/providers/Microsoft.Network/natGateways/mock-nat-gateway-2"
  }
  
  

  tags = {
    Environment = "Example"
    Project     = "VNetModuleTest"
  }
}


