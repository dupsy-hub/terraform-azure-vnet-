variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "tags" {
  type = map(string)
}

variable "subnet_id" {
  type = string
  description = "Subnet ID for the Application Gateway"
}

# variable "appservice_fqdn" {
#   type = string
#   description = "FQDN of the App Service (e.g. teleios.azurewebsites.net)"
# }
