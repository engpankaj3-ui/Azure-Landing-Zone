variable "name" {
  description = "Name of Application Gateway"
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group containing Application Gateway"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "subnet_id" {
  description = "Application Gateway subnet ID"
  type        = string
}

variable "public_ip_name" {
  description = "Application Gateway Public IP name"
  type        = string
}

variable "backend_ip_addresses" {
  description = "Private IP addresses of backend VMs"
  type        = list(string)
}

variable "tags" {
  description = "Tags for Application Gateway resources"
  type        = map(string)
  default     = {}
}