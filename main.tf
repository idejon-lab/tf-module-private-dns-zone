resource "azurerm_private_dns_zone" "this" {
  name                = var.zone_name
  resource_group_name = var.context.resource_group_name
  tags                = var.context.tags
}
resource "azurerm_private_dns_zone_virtual_network_link" "this" {
  for_each              = var.networks
  name                  = each.key
  resource_group_name   = var.context.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.this.name
  virtual_network_id    = each.value.id
  registration_enabled  = false
  tags                  = var.context.tags
}
resource "azurerm_private_dns_a_record" "this" {
  for_each            = var.records
  name                = each.key
  zone_name           = azurerm_private_dns_zone.this.name
  resource_group_name = var.context.resource_group_name
  ttl                 = 60
  records             = each.value
  tags                = var.context.tags
}
