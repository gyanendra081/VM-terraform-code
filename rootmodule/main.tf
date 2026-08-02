module "rgs" {
    source = "../Module/azurerm_resource_group"
    rgs = var.rgs
  
}
module "vnets" {
  source = "../Module/azurerm_virtual_network"
  vnets = var.vnets
  depends_on = [module.rgs]
}
module "subnets" {
  source = "../Module/azurerm_subnet"
  subnets = var.subnets
  depends_on = [ module.rgs, module.vnets ]
}
module "nics" {
  source = "../Module/azurerm_network_interface"
  nics = var.nics
  depends_on = [ module.rgs,module.subnets,module.vnets ]
}
module "vms" {
  source = "../Module/azurerm_linux_virtual_machine"
  vms = var.vms
  depends_on = [ module.rgs, module.nics ]
}