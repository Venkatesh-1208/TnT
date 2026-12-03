data "azurerm_role_definition" "contributor" {
  name = "Contributor"
}

data "azurerm_role_definition" "aks_rbac_cluster_admin" {
  name = "Azure Kubernetes Service RBAC Cluster Admin"
}

data "azurerm_role_definition" "aks_cluster_user" {
  name = "Azure Kubernetes Service Cluster User Role"
}

data "azurerm_role_definition" "key_vault_admin" {
  name = "Key Vault Administrator"
}

data "azurerm_role_definition" "reader" {
  name = "Reader"
}

resource "time_static" "pim_start" {}

# =============================================================================
# Azure PIM Eligible Role Assignments (Just-In-Time Privileged Access)
# =============================================================================

resource "azurerm_pim_eligible_role_assignment" "platform_admins_rg_contributor" {
  scope              = var.resource_group_id
  role_definition_id = data.azurerm_role_definition.contributor.id
  principal_id       = var.pim_groups.platform_admins_group_id

  schedule {
    start_date_time = time_static.pim_start.rfc3339
    expiration {
      duration_days = var.pim_eligibility_duration_days
    }
  }
}

resource "azurerm_pim_eligible_role_assignment" "platform_admins_aks_admin" {
  scope              = var.aks_cluster_id
  role_definition_id = data.azurerm_role_definition.aks_rbac_cluster_admin.id
  principal_id       = var.pim_groups.platform_admins_group_id

  schedule {
    start_date_time = time_static.pim_start.rfc3339
    expiration {
      duration_days = var.pim_eligibility_duration_days
    }
  }
}

resource "azurerm_pim_eligible_role_assignment" "platform_admins_kv_admin" {
  scope              = var.key_vault_id
  role_definition_id = data.azurerm_role_definition.key_vault_admin.id
  principal_id       = var.pim_groups.platform_admins_group_id

  schedule {
    start_date_time = time_static.pim_start.rfc3339
    expiration {
      duration_days = var.pim_eligibility_duration_days
    }
  }
}

resource "azurerm_pim_eligible_role_assignment" "run_operators_aks_admin" {
  scope              = var.aks_cluster_id
  role_definition_id = data.azurerm_role_definition.aks_rbac_cluster_admin.id
  principal_id       = var.pim_groups.run_operators_group_id

  schedule {
    start_date_time = time_static.pim_start.rfc3339
    expiration {
      duration_days = var.pim_eligibility_duration_days
    }
  }
}

resource "azurerm_pim_eligible_role_assignment" "db_admins_postgresql" {
  count              = var.database_type == "PostgreSQL PaaS" && var.postgresql_server_id != null ? 1 : 0
  scope              = var.postgresql_server_id
  role_definition_id = data.azurerm_role_definition.contributor.id
  principal_id       = var.pim_groups.db_admins_group_id

  schedule {
    start_date_time = time_static.pim_start.rfc3339
    expiration {
      duration_days = var.pim_eligibility_duration_days
    }
  }
}

resource "azurerm_pim_eligible_role_assignment" "db_admins_mssql" {
  count              = var.database_type == "Azure SQL" && var.mssql_server_id != null ? 1 : 0
  scope              = var.mssql_server_id
  role_definition_id = data.azurerm_role_definition.contributor.id
  principal_id       = var.pim_groups.db_admins_group_id

  schedule {
    start_date_time = time_static.pim_start.rfc3339
    expiration {
      duration_days = var.pim_eligibility_duration_days
    }
  }
}

# =============================================================================
# Standing Least-Privilege Read Access (Separation of Duties)
# =============================================================================

resource "azurerm_role_assignment" "run_rg_reader" {
  scope                = var.resource_group_id
  role_definition_name = "Reader"
  principal_id         = var.pim_groups.run_operators_group_id
}

resource "azurerm_role_assignment" "security_readers_rg" {
  scope                = var.resource_group_id
  role_definition_name = "Security Reader"
  principal_id         = var.pim_groups.security_readers_group_id
}

resource "azurerm_role_assignment" "app_team_aks_rbac_viewer" {
  scope                = var.aks_cluster_id
  role_definition_name = "Azure Kubernetes Service RBAC Viewer"
  principal_id         = var.pim_groups.app_team_group_id
}

resource "azurerm_role_assignment" "app_team_aks_cluster_user" {
  scope                = var.aks_cluster_id
  role_definition_name = "Azure Kubernetes Service Cluster User Role"
  principal_id         = var.pim_groups.app_team_group_id
}
