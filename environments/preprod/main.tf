module "resource_group" {
    source = "./modules/azurerm_resource_group"
    rgs=var.rgs
  
}

module "virtual_network" {
    source = "./modules/azurerm_virtual_network"
    depends_on = [ module.resource_group ]
    vnets=var.vnets
  
}

module "subnet" {
    source = "./modules/azurerm_subnet"
    depends_on = [ module.virtual_network ]
    snets=var.snets
  
}


module "public_ip" {
    source = "./modules/azurerm_public_ip"
    depends_on = [ module.resource_group ]
    pips=var.pips
  
}

module "virtual_machine" {
    source = "./modules/azurerm_virtual_machine"
    depends_on = [ module.subnet,module.public_ip ]
    vms = var.vms
   
}

module "keyvault" {

  source = "./modules/azurerm_azure_keyvault"

  keyvaults = var.keyvaults

}