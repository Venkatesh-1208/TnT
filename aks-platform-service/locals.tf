locals {
  env          = lower(var.environment)
  is_prod      = local.env == "prod"
  app_env_slug = "${var.application}-${local.env}"
  compact_slug = replace("${var.application}${local.env}", "-", "")

  # Workload size profile mapping (exact JIRA specification)
  # Small: 2 nodes, 4 vCPU, 8 GB | Medium: 3 nodes, 8 vCPU, 16 GB | Big: 3 nodes, 16 vCPU, 32 GB
  workload_profiles = {
    Small = {
      node_count = 2
      vcpu       = 4
      memory_gb  = 8
      vm_size    = var.worker_pool_skus.Small
    }
    Medium = {
      node_count = 3
      vcpu       = 8
      memory_gb  = 16
      vm_size    = var.worker_pool_skus.Medium
    }
    Big = {
      node_count = 3
      vcpu       = 16
      memory_gb  = 32
      vm_size    = var.worker_pool_skus.Big
    }
  }

  selected_workload = local.workload_profiles[var.workload_size]

  # Service-level mapping
  # RPO applies ONLY to the selected managed database (None = no app-data RPO).
  # Bronze/Silver DB retention: max 15 days prod, 8 days non-prod (subject to confirmation on 2-month note).
  # Gold DB RPO: max 15 minutes; retention governed by var.gold_db_retention_days (default 35d).
  standard_retention_days = local.is_prod ? 15 : 8

  service_level_profiles = {
    Bronze = {
      db_rpo_minutes            = 1440 # Max 24 hours
      db_rpo_label              = "24h"
      service_rto_hours         = 4
      db_retention_days         = local.standard_retention_days
      db_geo_redundant          = false
      db_zone_redundant_ha      = false
      db_backup_interval_hours  = 24
      aks_backup_retention_days = local.standard_retention_days
      pg_sku                    = "GP_Standard_D2ds_v5"
      sql_sku                   = "GP_Gen5_2"
    }
    Silver = {
      db_rpo_minutes            = 1440 # Max 24 hours
      db_rpo_label              = "24h"
      service_rto_hours         = 4
      db_retention_days         = local.standard_retention_days
      db_geo_redundant          = true
      db_zone_redundant_ha      = true
      db_backup_interval_hours  = 12
      aks_backup_retention_days = local.standard_retention_days
      pg_sku                    = "GP_Standard_D4ds_v5"
      sql_sku                   = "GP_Gen5_4"
    }
    Gold = {
      db_rpo_minutes            = 15 # Max 15 minutes
      db_rpo_label              = "15m"
      service_rto_hours         = 4
      db_retention_days         = var.gold_db_retention_days
      db_geo_redundant          = true
      db_zone_redundant_ha      = true
      db_backup_interval_hours  = 12
      aks_backup_retention_days = var.gold_db_retention_days
      pg_sku                    = "MO_Standard_E4ds_v5"
      sql_sku                   = "BC_Gen5_4" # Business Critical supports continuous log shipping & zone redundancy for <=15m RPO
    }
  }

  selected_sla = local.service_level_profiles[var.service_level]

  has_database      = var.database != "None"
  enable_postgresql = var.database == "PostgreSQL PaaS"
  enable_azure_sql  = var.database == "Azure SQL"

  effective_db_rpo = local.has_database ? local.selected_sla.db_rpo_label : "NotApplicable-StatelessOnly"

  # Derived central Argo CD instance for this environment
  central_argocd = var.central_argocd_instances[local.env]

  # Standardized application namespace
  app_namespace = "${var.application}-${local.env}"

  # Governance & Traceability Tags
  common_tags = {
    Application        = var.application
    Environment        = local.env
    GitRepository      = var.git_repository
    DnsName            = lower(var.dns_name)
    WorkloadSize       = var.workload_size
    ServiceLevel       = var.service_level
    DatabaseOption     = var.database
    DatabaseRPO        = local.effective_db_rpo
    ServiceRTO         = "${local.selected_sla.service_rto_hours}h"
    PersistenceModel   = "ExternalOnly-StatelessK8s"
    ComplianceBaseline = "${var.cis_benchmark.benchmark_name} (${var.cis_benchmark.benchmark_version})"
    CostCenter         = var.cost_center
    ApplicationOwner   = var.application_owner_email
    ManagedBy          = "Terraform"
    ServiceCatalogue   = "Standardized-Secure-AKS-Platform"
  }
}
