variable "location" {
  description = "Azure region"
  type        = string
  default     = "West Europe"
}

variable "resource_group_name" {
  description = "Resource group for Terraform state"
  type        = string
}

variable "storage_account_name" {
  description = "Globally unique storage account name"
  type        = string
}