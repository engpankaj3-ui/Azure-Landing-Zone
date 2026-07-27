resource "azurerm_key_vault" "kv" {

  for_each = var.keyvaults

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  tenant_id           = each.value.tenant_id

  sku_name = each.value.sku_name

  soft_delete_retention_days = 7

  purge_protection_enabled = false

  enabled_for_disk_encryption = true

}