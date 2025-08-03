locals {
  nat_gateway_config = {
    for i in range(var.nat_gateway_count) :
      "natgw-${i + 1}" => {
      name = "natgw-${i + 1}"
      zone = var.availability_zones[i % length(var.availability_zones)]
    }
  }
}
