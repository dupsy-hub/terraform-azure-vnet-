variable "name" {
  description = "The name for the NAT Gateway and a prefix for its associated resources."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Azure Resource Group in which to create the resources."
  type        = string
}

variable "location" {
  description = "The Azure region where the resources will be created (e.g., 'East US')."
  type        = string
}

variable "idle_timeout_in_minutes" {
  description = "The idle timeout for TCP connections, in minutes. Must be between 4 and 120."
  type        = number
  default     = 4
  validation {
    condition     = var.idle_timeout_in_minutes >= 4 && var.idle_timeout_in_minutes <= 120
    error_message = "The idle_timeout_in_minutes must be between 4 and 120."
  }
}

variable "availability_zones" {
  description = "A list of Availability Zones to spread the NAT Gateway and Public IP across for redundancy. E.g., ['1', '2', '3']."
  type        = list(string)
  default     = null
}

variable "tags" {
  description = "A map of tags to assign to the created resources."
  type        = map(string)
  default     = {}
}

variable "nat_gateway_count" {
  description = "Number of NAT gateways to create."
  type        = number
  default     = 1
}
