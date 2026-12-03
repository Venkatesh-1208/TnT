output "service_summary" {
  description = "Summary of the provisioned application platform, service level commitments, and persistence boundaries."
  value = {
    application       = var.application
    environment       = local.env
    git_repository    = var.git_repository
    dns_name          = lower(var.dns_name)
    workload_size     = var.workload_size
    worker_nodes      = local.selected_workload.node_count
    worker_vm_size    = local.selected_workload.vm_size
    system_nodes      = 2
    service_level     = var.service_level
    database_option   = var.database
    database_rpo      = local.effective_db_rpo
    service_rto       = "${local.selected_sla.service_rto_hours}h"
    persistence_model = "External database only; Kubernetes workloads must be stateless"
    cis_benchmark     = "${var.cis_benchmark.benchmark_name} (${var.cis_benchmark.benchmark_version})"
  }
}

output "resource_group_name" {
  description = "Primary Azure Resource Group name."
  value       = azurerm_resource_group.platform.name
}

output "aks_cluster_name" {
  description = "Provisioned AKS cluster name."
  value       = module.aks.cluster_name
}

output "aks_cluster_id" {
  description = "Provisioned AKS cluster resource ID."
  value       = module.aks.cluster_id
}

output "aks_oidc_issuer_url" {
  description = "AKS OIDC issuer URL used for Workload Identity."
  value       = module.aks.oidc_issuer_url
}

output "app_namespace" {
  description = "Dedicated Kubernetes namespace for application workloads."
  value       = local.app_namespace
}

output "app_gateway_fqdn" {
  description = "Application Gateway for Containers frontend FQDN (CNAME target for dns_name)."
  value       = module.app_gateway_containers.frontend_fqdn
}

output "key_vault_uri" {
  description = "Private Azure Key Vault URI."
  value       = module.key_vault.key_vault_uri
}

output "database_connection_info" {
  description = "Non-sensitive metadata for the provisioned external database (credentials reside in Key Vault)."
  value = local.enable_postgresql ? {
    type                  = "PostgreSQL PaaS"
    fqdn                  = module.database_postgresql[0].fqdn
    rpo_commitment        = local.effective_db_rpo
    backup_retention_days = local.selected_sla.db_retention_days
    key_vault_secret_ref  = "pg-connection-string"
    } : (local.enable_azure_sql ? {
      type                  = "Azure SQL"
      fqdn                  = module.database_mssql[0].fqdn
      rpo_commitment        = local.effective_db_rpo
      backup_retention_days = local.selected_sla.db_retention_days
      key_vault_secret_ref  = "mssql-connection-string"
      } : {
      type                  = "None"
      fqdn                  = null
      rpo_commitment        = "NotApplicable-StatelessOnly"
      backup_retention_days = 0
      key_vault_secret_ref  = null
  })
}

output "argocd_onboarding_manifests" {
  description = "Generated Argo CD AppProject, Application, and cluster registration descriptors for central Argo CD."
  value       = module.argocd_onboarding.onboarding_manifests
  sensitive   = true
}

output "grafana_dashboard_reference" {
  description = "Managed Grafana endpoint and provisioned dashboard JSON reference."
  value       = module.monitoring.grafana_reference
}
