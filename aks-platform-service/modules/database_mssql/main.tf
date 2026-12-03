resource "random_password" "mssql_admin" {
  length           = 28
  special          = true
  override_special = "!#$%&*()-_=+[]{}:?"
}

resource "azurerm_mssql_server" "primary" {
  name                          = "sql-${var.app_env_slug}"
  resource_group_name           = var.resource_group_name
  location                      = var.location
  version                       = "12.0"
  administrator_login           = "sqlplatformadmin"
  administrator_login_password  = random_password.mssql_admin.result
  minimum_tls_version           = "1.2"
  public_network_access_enabled = false
  tags                          = var.tags

  azuread_administrator {
    login_username = "pim-db-admins-${var.app_env_slug}"
    object_id      = var.aad_admin_group_object_id
  }
}

resource "azurerm_mssql_database" "app" {
  name               = "db-${var.application}"
  server_id          = azurerm_mssql_server.primary.id
  sku_name           = var.sku_name
  zone_redundant     = var.zone_redundant
  geo_backup_enabled = var.geo_backup_enabled
  tags               = var.tags

  short_term_retention_policy {
    retention_days           = var.short_term_retention_days
    backup_interval_in_hours = var.backup_interval_in_hours
  }
}

# Gold SLA: Secondary server + Failover Group for <= 15m RPO geo-resilience
resource "azurerm_mssql_server" "secondary" {
  count                         = var.enable_failover_group ? 1 : 0
  name                          = "sql-${var.app_env_slug}-dr"
  resource_group_name           = var.resource_group_name
  location                      = var.secondary_location
  version                       = "12.0"
  administrator_login           = "sqlplatformadmin"
  administrator_login_password  = random_password.mssql_admin.result
  minimum_tls_version           = "1.2"
  public_network_access_enabled = false
  tags                          = var.tags

  azuread_administrator {
    login_username = "pim-db-admins-${var.app_env_slug}"
    object_id      = var.aad_admin_group_object_id
  }
}

resource "azurerm_mssql_failover_group" "this" {
  count     = var.enable_failover_group ? 1 : 0
  name      = "fog-${var.app_env_slug}"
  server_id = azurerm_mssql_server.primary.id
  databases = [azurerm_mssql_database.app.id]
  tags      = var.tags

  partner_server {
    id = azurerm_mssql_server.secondary[0].id
  }

  read_write_endpoint_failover_policy {
    mode          = "Automatic"
    grace_minutes = 60
  }
}

# Private Endpoint Connectivity
resource "azurerm_private_endpoint" "mssql" {
  name                = "pe-sql-${var.app_env_slug}"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.private_endpoint_subnet_id
  tags                = var.tags

  private_service_connection {
    name                           = "psc-sql-${var.app_env_slug}"
    private_connection_resource_id = azurerm_mssql_server.primary.id
    subresource_names              = ["sqlServer"]
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name                 = "pdns-sql-group"
    private_dns_zone_ids = [var.private_dns_zone_id]
  }
}

# Auditing & Diagnostics -> Central Log Analytics (CIS SQL Benchmark)
resource "azurerm_mssql_server_extended_auditing_policy" "primary" {
  server_id              = azurerm_mssql_server.primary.id
  log_monitoring_enabled = true
}

resource "azurerm_monitor_diagnostic_setting" "mssql_db" {
  name                       = "diag-sqldb-${var.app_env_slug}"
  target_resource_id         = azurerm_mssql_database.app.id
  log_analytics_workspace_id = var.central_log_analytics_workspace_id

  enabled_log {
    category_group = "allLogs"
  }

  enabled_metric {
    category = "AllMetrics"
  }
}

# =============================================================================
# Store Database Connection Credentials in Key Vault (for ESO synchronization)
# =============================================================================

resource "azurerm_key_vault_secret" "mssql_host" {
  name         = "mssql-host"
  value        = var.enable_failover_group ? "${azurerm_mssql_failover_group.this[0].name}.database.windows.net" : azurerm_mssql_server.primary.fully_qualified_domain_name
  key_vault_id = var.key_vault_id
  tags         = var.tags
}

resource "azurerm_key_vault_secret" "mssql_database" {
  name         = "mssql-database"
  value        = azurerm_mssql_database.app.name
  key_vault_id = var.key_vault_id
  tags         = var.tags
}

resource "azurerm_key_vault_secret" "mssql_username" {
  name         = "mssql-admin-username"
  value        = azurerm_mssql_server.primary.administrator_login
  key_vault_id = var.key_vault_id
  tags         = var.tags
}

resource "azurerm_key_vault_secret" "mssql_password" {
  name         = "mssql-admin-password"
  value        = random_password.mssql_admin.result
  key_vault_id = var.key_vault_id
  tags         = var.tags
}

resource "azurerm_key_vault_secret" "mssql_connection_string" {
  name         = "mssql-connection-string"
  value        = "Server=tcp:${var.enable_failover_group ? "${azurerm_mssql_failover_group.this[0].name}.database.windows.net" : azurerm_mssql_server.primary.fully_qualified_domain_name},1433;Initial Catalog=${azurerm_mssql_database.app.name};Persist Security Info=False;User ID=${azurerm_mssql_server.primary.administrator_login};Password=${random_password.mssql_admin.result};MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;"
  key_vault_id = var.key_vault_id
  tags         = var.tags
}
