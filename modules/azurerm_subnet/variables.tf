variable "name" {
  description = "Name of the subnet"
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group containing the VNet"
  type        = string
}

variable "virtual_network_name" {
  description = "Name of the Virtual Network"
  type        = string
}

variable "address_prefixes" {
  description = "CIDR prefixes for the subnet"
  type        = list(string)
}

variable "service_endpoints" {
  description = "Azure service endpoints"
  type        = list(string)
  default     = []
}