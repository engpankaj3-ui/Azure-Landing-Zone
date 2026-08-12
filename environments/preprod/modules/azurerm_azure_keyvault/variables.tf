variable "keyvaults" {
  description = "Map of Azure Key Vaults"

  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    tenant_id           = string
    sku_name            = string
  }))
}