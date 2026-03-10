
resource "azurerm_virtual_network" "vnet" {
  name                = var.vnet_name
  location            = var.location
  resource_group_name = var.rg_name
  address_space       = [var.cidr]
}

resource "azurerm_subnet" "subnet" {
  name                 = var.subnet_name
  resource_group_name  = var.rg_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = [var.subnet_cidr]
}

// ## Testing a new subnet
// resource "azurerm_subnet" "app_gw_snet" {
//   name                 = var.appgw_snet_name
//   resource_group_name  = var.rg_name
//   virtual_network_name = azurerm_virtual_network.vnet.name
//   address_prefixes     = [var.appgw_snet_cidr]
// }