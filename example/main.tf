resource "azurerm_resource_group" "example" {
  name     = "rg-${var.name}"
  location = var.location
}
locals {
  context = {
    resource_group_name = azurerm_resource_group.example.name
    location            = azurerm_resource_group.example.location
    tags                = { environment = "dev", managed_by = "terraform", repo = "tf-module-private-dns-zone" }
  }
}
resource "azurerm_virtual_network" "example" {
  name                = "vnet-${var.name}"
  resource_group_name = azurerm_resource_group.example.name
  location            = var.location
  address_space       = ["10.240.0.0/16"]
}
module "example" {
  source    = "../"
  context   = local.context
  zone_name = "example.alz.internal"
  networks  = { test = { id = azurerm_virtual_network.example.id } }
  records   = { test = ["10.240.0.4"] }
}
