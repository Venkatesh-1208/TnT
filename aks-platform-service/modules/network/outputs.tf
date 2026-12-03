output "vnet_id" {
  value = azurerm_virtual_network.this.id
}

output "subnet_ids" {
  value = {
    aks                  = azurerm_subnet.aks.id
    agc                  = azurerm_subnet.agc.id
    private_endpoints    = azurerm_subnet.private_endpoints.id
    postgresql_delegated = var.enable_postgresql ? azurerm_subnet.postgresql[0].id : null
  }
}

output "private_dns_zone_ids" {
  value = {
    key_vault  = azurerm_private_dns_zone.key_vault.id
    postgresql = var.enable_postgresql ? azurerm_private_dns_zone.postgresql[0].id : null
    mssql      = var.enable_azure_sql ? azurerm_private_dns_zone.mssql[0].id : null
  }
}
