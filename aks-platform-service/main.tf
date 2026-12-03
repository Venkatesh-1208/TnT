data "azurerm_client_config" "current" {}

resource "random_string" "suffix" {
  length  = 4
  upper   = false
  special = false
}

# =============================================================================
# Primary Resource Group & AKS Snapshot Resource Group
# =============================================================================

resource "azurerm_resource_group" "platform" {
  name     = "rg-aks-${local.app_env_slug}"
  location = var.location
  tags     = local.common_tags
}

resource "azurerm_resource_group" "aks_snapshots" {
  count    = var.aks_backup_enabled ? 1 : 0
  name     = "rg-aks-snap-${local.app_env_slug}"
  location = var.location
  tags     = local.common_tags
}

# =============================================================================
# Networking, Subnets, NSGs & Private DNS
# =============================================================================

module "network" {
  source = "./modules/network"

  app_env_slug        = local.app_env_slug
  location            = azurerm_resource_group.platform.location
  resource_group_name = azurerm_resource_group.platform.name
  vnet_address_space  = var.vnet_address_space
  subnet_prefixes     = var.subnet_prefixes
  enable_postgresql   = local.enable_postgresql
  enable_azure_sql    = local.enable_azure_sql
  tags                = local.common_tags
}

# =============================================================================
# Key Vault with Private Endpoint (Authoritative Secret Store)
# =============================================================================

module "key_vault" {
  source = "./modules/key_vault"

  name                               = substr("kv-${local.compact_slug}-${random_string.suffix.result}", 0, 24)
  location                           = azurerm_resource_group.platform.location
  resource_group_name                = azurerm_resource_group.platform.name
  tenant_id                          = var.tenant_id
  private_endpoint_subnet_id         = module.network.subnet_ids.private_endpoints
  private_dns_zone_id                = module.network.private_dns_zone_ids.key_vault
  central_log_analytics_workspace_id = var.central_log_analytics_workspace_id
  terraform_principal_id             = data.azurerm_client_config.current.object_id
  tags                               = local.common_tags
}

# =============================================================================
# Azure Kubernetes Service (2-Node System Pool + Size-Driven Worker Pool)
# =============================================================================

module "aks" {
  source = "./modules/aks"

  app_env_slug                       = local.app_env_slug
  location                           = azurerm_resource_group.platform.location
  resource_group_name                = azurerm_resource_group.platform.name
  kubernetes_version                 = var.kubernetes_version
  system_pool_vm_size                = var.system_pool_vm_size
  worker_node_count                  = local.selected_workload.node_count
  worker_vm_size                     = local.selected_workload.vm_size
  aks_subnet_id                      = module.network.subnet_ids.aks
  pod_cidr                           = var.aks_pod_cidr
  service_cidr                       = var.aks_service_cidr
  dns_service_ip                     = var.aks_dns_service_ip
  private_cluster_enabled            = var.private_cluster_enabled
  authorized_ip_ranges               = var.authorized_ip_ranges
  admin_group_object_ids             = [var.pim_groups.platform_admins_group_id]
  central_log_analytics_workspace_id = var.central_log_analytics_workspace_id
  central_monitor_workspace_id       = var.central_monitor_workspace_id
  aks_backup_enabled                 = var.aks_backup_enabled
  aks_backup_retention_days          = local.selected_sla.aks_backup_retention_days
  snapshot_resource_group_id         = var.aks_backup_enabled ? azurerm_resource_group.aks_snapshots[0].id : null
  snapshot_resource_group_name       = var.aks_backup_enabled ? azurerm_resource_group.aks_snapshots[0].name : null
  app_namespace                      = local.app_namespace
  tags                               = local.common_tags
}

# =============================================================================
# Application Gateway for Containers (AGC) with WAF Policy
# =============================================================================

module "app_gateway_containers" {
  source = "./modules/app_gateway_containers"

  app_env_slug                       = local.app_env_slug
  location                           = azurerm_resource_group.platform.location
  resource_group_name                = azurerm_resource_group.platform.name
  agc_subnet_id                      = module.network.subnet_ids.agc
  waf_mode                           = var.waf_mode
  aks_oidc_issuer_url                = module.aks.oidc_issuer_url
  central_log_analytics_workspace_id = var.central_log_analytics_workspace_id
  tags                               = local.common_tags
}

# =============================================================================
# Managed External Databases (Optional: None, PostgreSQL PaaS, Azure SQL)
# =============================================================================

module "database_postgresql" {
  count  = local.enable_postgresql ? 1 : 0
  source = "./modules/database_postgresql"

  app_env_slug                       = local.app_env_slug
  application                        = var.application
  environment                        = local.env
  location                           = azurerm_resource_group.platform.location
  resource_group_name                = azurerm_resource_group.platform.name
  postgresql_version                 = var.postgresql_version
  sku_name                           = local.selected_sla.pg_sku
  storage_mb                         = var.postgresql_storage_mb
  delegated_subnet_id                = module.network.subnet_ids.postgresql_delegated
  private_dns_zone_id                = module.network.private_dns_zone_ids.postgresql
  backup_retention_days              = local.selected_sla.db_retention_days
  geo_redundant_backup_enabled       = local.selected_sla.db_geo_redundant
  zone_redundant_ha_enabled          = local.selected_sla.db_zone_redundant_ha
  key_vault_id                       = module.key_vault.key_vault_id
  aad_admin_group_object_id          = var.pim_groups.db_admins_group_id
  tenant_id                          = var.tenant_id
  central_log_analytics_workspace_id = var.central_log_analytics_workspace_id
  tags                               = local.common_tags

  depends_on = [module.key_vault]
}

module "database_mssql" {
  count  = local.enable_azure_sql ? 1 : 0
  source = "./modules/database_mssql"

  app_env_slug                       = local.app_env_slug
  application                        = var.application
  environment                        = local.env
  location                           = azurerm_resource_group.platform.location
  secondary_location                 = var.secondary_location
  resource_group_name                = azurerm_resource_group.platform.name
  sku_name                           = local.selected_sla.sql_sku
  private_endpoint_subnet_id         = module.network.subnet_ids.private_endpoints
  private_dns_zone_id                = module.network.private_dns_zone_ids.mssql
  short_term_retention_days          = local.selected_sla.db_retention_days
  backup_interval_in_hours           = local.selected_sla.db_backup_interval_hours
  geo_backup_enabled                 = local.selected_sla.db_geo_redundant
  zone_redundant                     = local.selected_sla.db_zone_redundant_ha
  enable_failover_group              = var.service_level == "Gold"
  key_vault_id                       = module.key_vault.key_vault_id
  aad_admin_group_object_id          = var.pim_groups.db_admins_group_id
  central_log_analytics_workspace_id = var.central_log_analytics_workspace_id
  tags                               = local.common_tags

  depends_on = [module.key_vault]
}

# =============================================================================
# Kubernetes Platform Add-ons, Default-Deny NetPol, Isolation & Secrets
# =============================================================================

module "k8s_platform" {
  source = "./modules/k8s_platform"

  app_env_slug                      = local.app_env_slug
  application                       = var.application
  environment                       = local.env
  app_namespace                     = local.app_namespace
  location                          = azurerm_resource_group.platform.location
  resource_group_name               = azurerm_resource_group.platform.name
  dns_name                          = lower(var.dns_name)
  aks_oidc_issuer_url               = module.aks.oidc_issuer_url
  key_vault_id                      = module.key_vault.key_vault_id
  key_vault_uri                     = module.key_vault.key_vault_uri
  alb_controller_identity_client_id = module.app_gateway_containers.alb_identity_client_id
  alb_id                            = module.app_gateway_containers.alb_id
  alb_frontend_name                 = module.app_gateway_containers.alb_frontend_name
  waf_security_policy_name          = module.app_gateway_containers.security_policy_name
  cert_manager_acme_email           = var.cert_manager_acme_email
  cert_manager_acme_server          = var.cert_manager_acme_server
  database_type                     = var.database
  allowed_egress_cidrs              = var.allowed_egress_cidrs
  postgresql_subnet_cidr            = var.subnet_prefixes.postgresql_delegated
  private_endpoint_subnet_cidr      = var.subnet_prefixes.private_endpoints
  tags                              = local.common_tags

  depends_on = [
    module.aks,
    module.key_vault,
    module.app_gateway_containers,
  ]
}

# =============================================================================
# Central Argo CD Onboarding (One Central Argo CD per Environment)
# =============================================================================

module "argocd_onboarding" {
  source = "./modules/argocd_onboarding"

  application            = var.application
  environment            = local.env
  app_namespace          = local.app_namespace
  git_repository         = var.git_repository
  gitops_target_revision = var.gitops_target_revision
  gitops_path            = var.gitops_path
  authorized_prefixes    = var.authorized_git_org_prefixes
  argocd_url             = local.central_argocd.url
  argocd_namespace       = local.central_argocd.namespace
  aks_cluster_name       = module.aks.cluster_name
  aks_cluster_server     = module.aks.kube_config.host
  aks_cluster_ca_data    = module.aks.kube_config.cluster_ca_certificate
  app_team_group_id      = var.pim_groups.app_team_group_id
  run_group_id           = var.pim_groups.run_operators_group_id
}

# =============================================================================
# Central Monitoring, Alerting & Managed Grafana Dashboards
# =============================================================================

module "monitoring" {
  source = "./modules/monitoring"

  app_env_slug                       = local.app_env_slug
  application                        = var.application
  environment                        = local.env
  location                           = azurerm_resource_group.platform.location
  resource_group_name                = azurerm_resource_group.platform.name
  central_log_analytics_workspace_id = var.central_log_analytics_workspace_id
  central_managed_grafana_id         = var.central_managed_grafana_id
  central_managed_grafana_endpoint   = var.central_managed_grafana_endpoint
  aks_cluster_id                     = module.aks.cluster_id
  alb_id                             = module.app_gateway_containers.alb_id
  database_type                      = var.database
  postgresql_server_id               = local.enable_postgresql ? module.database_postgresql[0].server_id : null
  mssql_database_id                  = local.enable_azure_sql ? module.database_mssql[0].database_id : null
  action_group_id                    = var.alert_action_group_id
  app_team_group_id                  = var.pim_groups.app_team_group_id
  run_operators_group_id             = var.pim_groups.run_operators_group_id
  tags                               = local.common_tags
}

# =============================================================================
# Azure PIM Eligible Role Assignments & Least-Privilege Access
# =============================================================================

module "iam_pim" {
  source = "./modules/iam_pim"

  resource_group_id             = azurerm_resource_group.platform.id
  aks_cluster_id                = module.aks.cluster_id
  key_vault_id                  = module.key_vault.key_vault_id
  database_type                 = var.database
  postgresql_server_id          = local.enable_postgresql ? module.database_postgresql[0].server_id : null
  mssql_server_id               = local.enable_azure_sql ? module.database_mssql[0].server_id : null
  pim_groups                    = var.pim_groups
  pim_eligibility_duration_days = var.pim_eligibility_duration_days
}

# =============================================================================
# CIS Compliance Baseline & Policy Assignment
# =============================================================================

module "cis_compliance" {
  source = "./modules/cis_compliance"

  app_env_slug      = local.app_env_slug
  location          = azurerm_resource_group.platform.location
  resource_group_id = azurerm_resource_group.platform.id
  benchmark_name    = var.cis_benchmark.benchmark_name
  benchmark_version = var.cis_benchmark.benchmark_version
  policy_set_id     = var.cis_benchmark.policy_set_id
  enforcement_mode  = var.cis_benchmark.enforcement_mode
}
