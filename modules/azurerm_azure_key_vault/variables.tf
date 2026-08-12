variable "name" {
  description = "Name of Azure Key Vault"
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group containing Key Vault"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "tenant_id" {
  description = "Azure Tenant ID"
  type        = string
}

variable "tags" {
  description = "Tags for Key Vault"
  type        = map(string)
  default     = {}
}