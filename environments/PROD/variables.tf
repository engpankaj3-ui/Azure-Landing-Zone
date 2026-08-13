variable "location" {
  description = "Azure region"
  type        = string
}

variable "tenant_id" {
  description = "Azure Tenant ID"
  type        = string
}

variable "rg_01_name" {
  description = "Primary Resource Group name"
  type        = string
}

variable "rg_02_name" {
  description = "Secondary Resource Group name"
  type        = string
}

variable "vnet_name" {
  description = "Virtual Network name"
  type        = string
}

variable "vnet_address_space" {
  description = "Virtual Network address space"
  type        = list(string)
}

variable "vm_subnet_01_name" {
  description = "First VM subnet name"
  type        = string
}

variable "vm_subnet_01_prefix" {
  description = "First VM subnet CIDR"
  type        = list(string)
}

variable "vm_subnet_02_name" {
  description = "Second VM subnet name"
  type        = string
}

variable "vm_subnet_02_prefix" {
  description = "Second VM subnet CIDR"
  type        = list(string)
}

variable "bastion_subnet_prefix" {
  description = "Azure Bastion subnet CIDR"
  type        = list(string)
}

variable "appgw_subnet_name" {
  description = "Application Gateway subnet name"
  type        = string
}

variable "appgw_subnet_prefix" {
  description = "Application Gateway subnet CIDR"
  type        = list(string)
}

variable "vm_size" {
  description = "Azure VM size"
  type        = string
}

variable "admin_username" {
  description = "VM administrator username"
  type        = string
  sensitive   = true
}



variable "bastion_name" {
  description = "Azure Bastion name"
  type        = string
}

variable "appgw_name" {
  description = "Application Gateway name"
  type        = string
}

variable "key_vault_name" {
  description = "Azure Key Vault name"
  type        = string
}

variable "ssh_public_key" {
  description = "SSH public key for Linux VM authentication"
  type        = string
  sensitive   = true
}