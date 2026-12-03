output "server_id" {
  value = azurerm_mssql_server.primary.id
}

output "database_id" {
  value = azurerm_mssql_database.app.id
}

output "fqdn" {
  value = var.enable_failover_group ? "${azurerm_mssql_failover_group.this[0].name}.database.windows.net" : azurerm_mssql_server.primary.fully_qualified_domain_name
}

output "database_name" {
  value = azurerm_mssql_database.app.name
}
