variable "name" {
  description = "Name of the Azure Bastion"
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group containing Bastion"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "subnet_id" {
  description = "AzureBastionSubnet ID"
  type        = string
}

variable "public_ip_name" {
  description = "Name of Bastion Public IP"
  type        = string
}

variable "tags" {
  description = "Tags for Bastion resources"
  type        = map(string)
  default     = {}
}