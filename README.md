Terraform Azure VNet Module
This module creates an Azure Virtual Network (VNet) with dynamically defined public subnets and one private subnet. It allows for the optional association of an existing NAT Gateway with the private subnet for outbound internet access.

Usage
To use this module, include it in your Terraform configuration and provide the required variables.

module "vnet" {
  source = "app.terraform.io/your-org/vnet/azure" # Replace 'your-org' with your Terraform Cloud organization name
  version = "1.0.0" # Use the appropriate version

  resource_group_name  = "my-ecommerce-rg"
  location             = "East US"
  vnet_name            = "ecommerce-vnet"
  vnet_address_space   = "10.0.0.0/16"

  public_subnets = {
    "web" = {
      name = "public-web-subnet"
      cidr = "10.0.1.0/24"
    },
    "app" = {
      name = "public-app-subnet"
      cidr = "10.0.2.0/24"
    }
  }

  private_subnet_1_name = "private-data-subnet"
  private_subnet_1_cidr = "10.0.3.0/24"

  # Optional: Provide the ID of an existing NAT Gateway to associate with the private subnet
  # nat_gateway_id = azurerm_nat_gateway.example.id # Example of referencing a NAT Gateway from another resource/module

  tags = {
    Environment = "Dev"
    Project     = "E-Commerce"
  }
}

Inputs
Name

Description

Type

Default

Required

resource_group_name

The name of the Azure Resource Group to deploy resources into.

string

n/a

yes

location

The Azure region where the resources will be deployed.

string

n/a

yes

vnet_name

The name of the Virtual Network (VNet).

string

n/a

yes

vnet_address_space

The CIDR block for the Virtual Network (e.g., '10.0.0.0/16').

string

n/a

yes

public_subnets

A map defining the public subnets to create. Each key is an identifier and each value is an object with 'name' and 'cidr' attributes.

map(object({ name = string, cidr = string }))

n/a

yes

private_subnet_1_name

The name of the private subnet.

string

n/a

yes

private_subnet_1_cidr

The CIDR block for the private subnet (e.g., '10.0.3.0/24').

string

n/a

yes

nat_gateway_id

The ID of the NAT Gateway to associate with the private subnet. Leave null if no NAT Gateway association is desired.

string

null

no

tags

A map of tags to assign to the resources.

map(string)

{}

no

Outputs
Name

Description

vnet_id

The ID of the Virtual Network.

vnet_name

The name of the Virtual Network.

public_subnet_ids

A map of IDs for the created public subnets (keyed by the input map keys).

public_subnet_names

A map of names for the created public subnets (keyed by the input map keys).

private_subnet_1_id

The ID of the private subnet.

private_subnet_ids

A list of IDs for all private subnets.

resource_group_name

The name of the resource group used by the module.
