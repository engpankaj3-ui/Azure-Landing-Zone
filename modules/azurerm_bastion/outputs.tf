output "id" {
  description = "Azure Bastion ID"
  value       = azurerm_bastion_host.this.id
}

output "name" {
  description = "Azure Bastion name"
  value       = azurerm_bastion_host.this.name
}

output "public_ip_id" {
  description = "Bastion Public IP ID"
  value       = azurerm_public_ip.this.id
}

output "public_ip_address" {
  description = "Bastion Public IP address"
  value       = azurerm_public_ip.this.ip_address
}