output "resource_group_01" {
  description = "Primary Resource Group"
  value       = module.rg_01.name
}

output "resource_group_02" {
  description = "Secondary Resource Group"
  value       = module.rg_02.name
}

output "vnet_name" {
  description = "Virtual Network"
  value       = module.vnet.name
}

output "vm01_private_ip" {
  description = "VM01 private IP"
  value       = module.vm01.private_ip
}

output "vm02_private_ip" {
  description = "VM02 private IP"
  value       = module.vm02.private_ip
}

output "vm03_private_ip" {
  description = "VM03 private IP"
  value       = module.vm03.private_ip
}

output "vm04_private_ip" {
  description = "VM04 private IP"
  value       = module.vm04.private_ip
}

output "bastion_name" {
  description = "Azure Bastion"
  value       = module.bastion.name
}

output "bastion_public_ip" {
  description = "Bastion Public IP"
  value       = module.bastion.public_ip_address
}

output "application_gateway_name" {
  description = "Application Gateway"
  value       = module.application_gateway.name
}

output "application_gateway_public_ip" {
  description = "Application Gateway Public IP"
  value       = module.application_gateway.public_ip_address
}

output "key_vault_name" {
  description = "Key Vault"
  value       = module.key_vault.name
}