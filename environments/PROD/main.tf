locals {
  common_tags = {
    Environment = "PROD"
    ManagedBy   = "Terraform"
    Project     = "Azure-Landing-Zone"
  }
}

# ---------------------------------------------------------
# RESOURCE GROUPS
# ---------------------------------------------------------

module "rg_01" {
  source = "../../modules/azurerm_resource_group"

  name     = var.rg_01_name
  location = var.location
  tags     = local.common_tags
}

module "rg_02" {
  source = "../../modules/azurerm_resource_group"

  name     = var.rg_02_name
  location = var.location
  tags     = local.common_tags
}

# ---------------------------------------------------------
# VNET
# ---------------------------------------------------------

module "vnet" {
  source = "../../modules/azurerm_virtual_network"

  name                = var.vnet_name
  resource_group_name = module.rg_01.name
  location            = var.location
  address_space       = var.vnet_address_space
  tags                = local.common_tags
}

# ---------------------------------------------------------
# VM SUBNET 01
# ---------------------------------------------------------

module "vm_subnet_01" {
  source = "../../modules/azurerm_subnet"

  name                 = var.vm_subnet_01_name
  resource_group_name  = module.rg_01.name
  virtual_network_name = module.vnet.name
  address_prefixes     = var.vm_subnet_01_prefix
}

# ---------------------------------------------------------
# VM SUBNET 02
# ---------------------------------------------------------

module "vm_subnet_02" {
  source = "../../modules/azurerm_subnet"

  name                 = var.vm_subnet_02_name
  resource_group_name  = module.rg_01.name
  virtual_network_name = module.vnet.name
  address_prefixes     = var.vm_subnet_02_prefix
}

# ---------------------------------------------------------
# AZURE BASTION SUBNET
# ---------------------------------------------------------

module "bastion_subnet" {
  source = "../../modules/azurerm_subnet"

  name                 = "AzureBastionSubnet"
  resource_group_name  = module.rg_01.name
  virtual_network_name = module.vnet.name
  address_prefixes     = var.bastion_subnet_prefix
}

# ---------------------------------------------------------
# APPLICATION GATEWAY SUBNET
# ---------------------------------------------------------

module "appgw_subnet" {
  source = "../../modules/azurerm_subnet"

  name                 = var.appgw_subnet_name
  resource_group_name  = module.rg_01.name
  virtual_network_name = module.vnet.name
  address_prefixes     = var.appgw_subnet_prefix
}

# ---------------------------------------------------------
# VM 01
# ---------------------------------------------------------

module "vm01" {
  source = "../../modules/azurerm_virtual_machine"

  name                = "vm01"
  resource_group_name = module.rg_01.name
  location            = var.location
  subnet_id           = module.vm_subnet_01.id

  vm_size        = var.vm_size
  admin_username = var.admin_username
  admin_password = var.admin_password

  tags = local.common_tags
}

# ---------------------------------------------------------
# VM 02
# ---------------------------------------------------------

module "vm02" {
  source = "../../modules/azurerm_virtual_machine"

  name                = "vm02"
  resource_group_name = module.rg_01.name
  location            = var.location
  subnet_id           = module.vm_subnet_01.id

  vm_size        = var.vm_size
  admin_username = var.admin_username
  admin_password = var.admin_password

  tags = local.common_tags
}

# ---------------------------------------------------------
# VM 03
# ---------------------------------------------------------

module "vm03" {
  source = "../../modules/azurerm_virtual_machine"

  name                = "vm03"
  resource_group_name = module.rg_01.name
  location            = var.location
  subnet_id           = module.vm_subnet_02.id

  vm_size        = var.vm_size
  admin_username = var.admin_username
  admin_password = var.admin_password

  tags = local.common_tags
}

# ---------------------------------------------------------
# VM 04
# ---------------------------------------------------------

module "vm04" {
  source = "../../modules/azurerm_virtual_machine"

  name                = "vm04"
  resource_group_name = module.rg_01.name
  location            = var.location
  subnet_id           = module.vm_subnet_02.id

  vm_size        = var.vm_size
  admin_username = var.admin_username
  admin_password = var.admin_password

  tags = local.common_tags
}

# ---------------------------------------------------------
# BASTION
# ---------------------------------------------------------

module "bastion" {
  source = "../../modules/azurerm_bastion"

  name                = var.bastion_name
  resource_group_name = module.rg_02.name
  location            = var.location
  subnet_id           = module.bastion_subnet.id
  public_ip_name      = "${var.bastion_name}-pip"

  tags = local.common_tags
}

# ---------------------------------------------------------
# APPLICATION GATEWAY
# ---------------------------------------------------------

module "application_gateway" {
  source = "../../modules/azurerm_application_gateway"

  name                = var.appgw_name
  resource_group_name = module.rg_02.name
  location            = var.location
  subnet_id           = module.appgw_subnet.id
  public_ip_name      = "${var.appgw_name}-pip"

  backend_ip_addresses = [
    module.vm01.private_ip,
    module.vm02.private_ip,
    module.vm03.private_ip,
    module.vm04.private_ip
  ]

  tags = local.common_tags
}

# ---------------------------------------------------------
# KEY VAULT
# ---------------------------------------------------------

module "key_vault" {
  source = "../../modules/azurerm_azure_key_vault"

  name                = var.key_vault_name
  resource_group_name = module.rg_02.name
  location            = var.location
  tenant_id           = var.tenant_id

  tags = local.common_tags
}