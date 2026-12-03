data "azurerm_client_config" "current" {}

resource "random_string" "backup_sa" {
  count   = var.aks_backup_enabled ? 1 : 0
  length  = 6
  upper   = false
  special = false
}

# =============================================================================
# Azure Kubernetes Service Cluster
# - Always 2-node system pool with CriticalAddonsOnly taint
# - Dedicated size-driven worker pool for application workloads
# - Azure CNI Overlay + Cilium eBPF network policies
# - Entra ID RBAC (local accounts disabled), Azure Policy, Defender, OMS
# =============================================================================

resource "azurerm_kubernetes_cluster" "this" {
  name                              = "aks-${var.app_env_slug}"
  location                          = var.location
  resource_group_name               = var.resource_group_name
  dns_prefix                        = "aks-${var.app_env_slug}"
  kubernetes_version                = var.kubernetes_version
  sku_tier                          = "Standard"
  private_cluster_enabled           = var.private_cluster_enabled
  local_account_disabled            = true
  role_based_access_control_enabled = true
  oidc_issuer_enabled               = true
  workload_identity_enabled         = true
  azure_policy_enabled              = true
  image_cleaner_enabled             = true
  image_cleaner_interval_hours      = 48
  tags                              = var.tags

  default_node_pool {
    name                         = "system"
    node_count                   = 2
    vm_size                      = var.system_pool_vm_size
    vnet_subnet_id               = var.aks_subnet_id
    only_critical_addons_enabled = true
    os_disk_type                 = "Managed"
    os_sku                       = "AzureLinux"
    zones                        = ["1", "2"]

    upgrade_settings {
      max_surge = "10%"
    }

    tags = merge(var.tags, {
      NodePoolRole = "System-CriticalAddonsOnly"
    })
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin      = "azure"
    network_plugin_mode = "overlay"
    network_data_plane  = "cilium"
    network_policy      = "cilium"
    pod_cidr            = var.pod_cidr
    service_cidr        = var.service_cidr
    dns_service_ip      = var.dns_service_ip
    load_balancer_sku   = "standard"
  }

  azure_active_directory_role_based_access_control {
    tenant_id              = data.azurerm_client_config.current.tenant_id
    admin_group_object_ids = var.admin_group_object_ids
    azure_rbac_enabled     = true
  }

  oms_agent {
    log_analytics_workspace_id      = var.central_log_analytics_workspace_id
    msi_auth_for_monitoring_enabled = true
  }

  microsoft_defender {
    log_analytics_workspace_id = var.central_log_analytics_workspace_id
  }

  dynamic "monitor_metrics" {
    for_each = var.central_monitor_workspace_id != null ? [1] : []
    content {
      annotations_allowed = null
      labels_allowed      = null
    }
  }

  dynamic "api_server_access_profile" {
    for_each = !var.private_cluster_enabled && length(var.authorized_ip_ranges) > 0 ? [1] : []
    content {
      authorized_ip_ranges = var.authorized_ip_ranges
    }
  }
}

# =============================================================================
# Dedicated Application Worker Node Pool (Small / Medium / Big)
# =============================================================================

resource "azurerm_kubernetes_cluster_node_pool" "worker" {
  name                  = "worker"
  kubernetes_cluster_id = azurerm_kubernetes_cluster.this.id
  vm_size               = var.worker_vm_size
  node_count            = var.worker_node_count
  vnet_subnet_id        = var.aks_subnet_id
  mode                  = "User"
  os_disk_type          = "Managed"
  os_sku                = "AzureLinux"
  zones                 = ["1", "2", "3"]

  node_labels = {
    "nodepool"      = "worker"
    "workload-tier" = "application"
  }

  upgrade_settings {
    max_surge = "33%"
  }

  tags = merge(var.tags, {
    NodePoolRole = "Application-WorkerOnly"
  })
}

# =============================================================================
# AKS Diagnostic Settings -> Central Log Analytics (Audit & Control Plane Logs)
# =============================================================================

resource "azurerm_monitor_diagnostic_setting" "aks" {
  name                       = "diag-aks-${var.app_env_slug}"
  target_resource_id         = azurerm_kubernetes_cluster.this.id
  log_analytics_workspace_id = var.central_log_analytics_workspace_id

  enabled_log {
    category = "kube-apiserver"
  }
  enabled_log {
    category = "kube-audit"
  }
  enabled_log {
    category = "kube-audit-admin"
  }
  enabled_log {
    category = "kube-controller-manager"
  }
  enabled_log {
    category = "kube-scheduler"
  }
  enabled_log {
    category = "cluster-autoscaler"
  }
  enabled_log {
    category = "guard"
  }

  enabled_metric {
    category = "AllMetrics"
  }
}

# =============================================================================
# Kubernetes Configuration & Cluster-Resource Backup (Non-Authoritative for App Data)
# =============================================================================

resource "azurerm_storage_account" "aks_backup" {
  count                           = var.aks_backup_enabled ? 1 : 0
  name                            = substr(replace("staksbk${var.app_env_slug}${random_string.backup_sa[0].result}", "-", ""), 0, 24)
  resource_group_name             = var.resource_group_name
  location                        = var.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  min_tls_version                 = "TLS1_2"
  allow_nested_items_to_be_public = false
  https_traffic_only_enabled      = true
  tags                            = var.tags
}

resource "azurerm_storage_container" "aks_backup" {
  count                 = var.aks_backup_enabled ? 1 : 0
  name                  = "aks-cluster-backup"
  storage_account_id    = azurerm_storage_account.aks_backup[0].id
  container_access_type = "private"
}

resource "azurerm_data_protection_backup_vault" "aks" {
  count               = var.aks_backup_enabled ? 1 : 0
  name                = "bvault-aks-${var.app_env_slug}"
  resource_group_name = var.resource_group_name
  location            = var.location
  datastore_type      = "VaultStore"
  redundancy          = "LocallyRedundant"
  tags                = var.tags

  identity {
    type = "SystemAssigned"
  }
}

resource "azurerm_kubernetes_cluster_extension" "aks_backup" {
  count             = var.aks_backup_enabled ? 1 : 0
  name              = "azure-aks-backup"
  cluster_id        = azurerm_kubernetes_cluster.this.id
  extension_type    = "Microsoft.DataProtection.Kubernetes"
  release_train     = "stable"
  release_namespace = "dataprotection-microsoft"

  configuration_settings = {
    "configuration.backupStorageLocation.bucket"                = azurerm_storage_container.aks_backup[0].name
    "configuration.backupStorageLocation.config.resourceGroup"  = var.resource_group_name
    "configuration.backupStorageLocation.config.storageAccount" = azurerm_storage_account.aks_backup[0].name
    "configuration.backupStorageLocation.config.subscriptionId" = data.azurerm_client_config.current.subscription_id
    "credentials.tenantId"                                      = data.azurerm_client_config.current.tenant_id
  }

  depends_on = [azurerm_kubernetes_cluster_node_pool.worker]
}

resource "azurerm_kubernetes_cluster_trusted_access_role_binding" "aks_backup" {
  count                 = var.aks_backup_enabled ? 1 : 0
  kubernetes_cluster_id = azurerm_kubernetes_cluster.this.id
  name                  = "aks-backup-trusted-access"
  roles                 = ["Microsoft.DataProtection/backupVaults/backup-operator"]
  source_resource_id    = azurerm_data_protection_backup_vault.aks[0].id
}

resource "azurerm_role_assignment" "backup_vault_snapshot_contributor" {
  count                = var.aks_backup_enabled ? 1 : 0
  scope                = var.snapshot_resource_group_id
  role_definition_name = "Contributor"
  principal_id         = azurerm_data_protection_backup_vault.aks[0].identity[0].principal_id
}

resource "azurerm_role_assignment" "backup_vault_aks_reader" {
  count                = var.aks_backup_enabled ? 1 : 0
  scope                = azurerm_kubernetes_cluster.this.id
  role_definition_name = "Reader"
  principal_id         = azurerm_data_protection_backup_vault.aks[0].identity[0].principal_id
}

resource "azurerm_role_assignment" "aks_ext_storage_blob_contributor" {
  count                = var.aks_backup_enabled ? 1 : 0
  scope                = azurerm_storage_account.aks_backup[0].id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azurerm_kubernetes_cluster_extension.aks_backup[0].aks_assigned_identity[0].principal_id
}

resource "azurerm_data_protection_backup_policy_kubernetes_cluster" "aks" {
  count               = var.aks_backup_enabled ? 1 : 0
  name                = "bkpol-aks-${var.app_env_slug}"
  resource_group_name = var.resource_group_name
  vault_name          = azurerm_data_protection_backup_vault.aks[0].name

  backup_repeating_time_intervals = ["R/2026-01-01T02:00:00+00:00/P1D"]
  time_zone                       = "UTC"

  default_retention_rule {
    life_cycle {
      duration        = "P${var.aks_backup_retention_days}D"
      data_store_type = "OperationalStore"
    }
  }
}

resource "azurerm_data_protection_backup_instance_kubernetes_cluster" "aks" {
  count                        = var.aks_backup_enabled ? 1 : 0
  name                         = "bkins-aks-${var.app_env_slug}"
  location                     = var.location
  vault_id                     = azurerm_data_protection_backup_vault.aks[0].id
  kubernetes_cluster_id        = azurerm_kubernetes_cluster.this.id
  snapshot_resource_group_name = var.snapshot_resource_group_name
  backup_policy_id             = azurerm_data_protection_backup_policy_kubernetes_cluster.aks[0].id

  # Volume snapshots disabled by platform policy: persistent app data must reside in external managed DBs.
  backup_datasource_parameters {
    cluster_scoped_resources_enabled = true
    volume_snapshot_enabled          = false
    included_namespaces              = [var.app_namespace, "cert-manager", "external-secrets", "azure-alb-system"]
  }

  depends_on = [
    azurerm_kubernetes_cluster_extension.aks_backup,
    azurerm_kubernetes_cluster_trusted_access_role_binding.aks_backup,
    azurerm_role_assignment.backup_vault_snapshot_contributor,
    azurerm_role_assignment.backup_vault_aks_reader,
    azurerm_role_assignment.aks_ext_storage_blob_contributor,
  ]
}
