# =============================================================================
# Mandatory Service Request Inputs
# =============================================================================

variable "application" {
  description = "Mandatory application name or identifier (lowercase alphanumeric and hyphens, 2-20 chars)."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,19}$", var.application)) && !endswith(var.application, "-")
    error_message = "application must be 2-20 lowercase alphanumeric characters or hyphens, starting with a letter and not ending with a hyphen."
  }
}

variable "environment" {
  description = "Mandatory environment classification matching central Argo CD instances (dev, test, acc, prod)."
  type        = string

  validation {
    condition     = contains(["dev", "test", "acc", "prod"], lower(var.environment))
    error_message = "environment must be one of: dev, test, acc, prod."
  }
}

variable "git_repository" {
  description = "Mandatory authorized Git repository URL used by central Argo CD for GitOps application deployment."
  type        = string

  validation {
    condition     = can(regex("^(https://|ssh://git@|git@)[a-zA-Z0-9._-]+[:/][a-zA-Z0-9._/-]+(\\.git)?$", var.git_repository))
    error_message = "git_repository must be a valid HTTPS or SSH Git repository URL."
  }
}

variable "dns_name" {
  description = "Mandatory DNS name (FQDN) required for accessing the application via Application Gateway for Containers (may be a temporary name)."
  type        = string

  validation {
    condition     = can(regex("^([a-z0-9]([-a-z0-9]{0,61}[a-z0-9])?\\.)+[a-z]{2,63}$", lower(var.dns_name)))
    error_message = "dns_name must be a valid lowercase fully qualified domain name (e.g., app.dev.example.internal)."
  }
}

variable "workload_size" {
  description = "Standardized worker pool workload size: Small (2x 4vCPU/8GB), Medium (3x 8vCPU/16GB), Big (3x 16vCPU/32GB)."
  type        = string

  validation {
    condition     = contains(["Small", "Medium", "Big"], var.workload_size)
    error_message = "workload_size must be one of: Small, Medium, Big."
  }
}

variable "service_level" {
  description = "Service level driving database RPO, backup retention, HA, and service RTO commitments: Bronze, Silver, Gold."
  type        = string

  validation {
    condition     = contains(["Bronze", "Silver", "Gold"], var.service_level)
    error_message = "service_level must be one of: Bronze, Silver, Gold."
  }
}

variable "database" {
  description = "Optional managed external database option: None, PostgreSQL PaaS, or Azure SQL. In-cluster databases are prohibited."
  type        = string

  validation {
    condition     = contains(["None", "PostgreSQL PaaS", "Azure SQL"], var.database)
    error_message = "database must be one of: None, PostgreSQL PaaS, Azure SQL."
  }
}

# =============================================================================
# Azure Subscription, Location & Shared Platform Integration Inputs
# =============================================================================

variable "subscription_id" {
  description = "Target Azure subscription ID for provisioning the application platform."
  type        = string
}

variable "tenant_id" {
  description = "Microsoft Entra ID tenant ID."
  type        = string
}

variable "location" {
  description = "Primary Azure region (e.g., westeurope, northeurope)."
  type        = string
  default     = "westeurope"
}

variable "secondary_location" {
  description = "Paired/secondary Azure region used for Gold service-level geo-redundancy or failover groups."
  type        = string
  default     = "northeurope"
}

variable "cost_center" {
  description = "Billing/cost center identifier for FinOps and chargeback."
  type        = string
  default     = "platform-shared"
}

variable "application_owner_email" {
  description = "Contact email for the owning application team."
  type        = string
}

variable "gitops_target_revision" {
  description = "Git branch, tag, or commit tracked by Argo CD for this environment."
  type        = string
  default     = "HEAD"
}

variable "gitops_path" {
  description = "Path within the authorized Git repository containing Kubernetes manifests or Helm chart."
  type        = string
  default     = "deploy"
}

variable "authorized_git_org_prefixes" {
  description = "Allowlisted Git organization URL prefixes permitted for Argo CD onboarding."
  type        = list(string)
  default     = ["https://github.com/", "https://dev.azure.com/", "ssh://git@", "git@"]
}

# =============================================================================
# Network & DNS Configuration
# =============================================================================

variable "vnet_address_space" {
  description = "Address space for the application platform virtual network."
  type        = list(string)
  default     = ["10.200.0.0/16"]
}

variable "subnet_prefixes" {
  description = "CIDR blocks for standardized subnets (aks, agc, private_endpoints, postgresql_delegated)."
  type = object({
    aks                  = string
    agc                  = string
    private_endpoints    = string
    postgresql_delegated = string
  })
  default = {
    aks                  = "10.200.0.0/20"
    agc                  = "10.200.16.0/24"
    private_endpoints    = "10.200.17.0/24"
    postgresql_delegated = "10.200.18.0/24"
  }
}

variable "aks_pod_cidr" {
  description = "Overlay pod CIDR used by Azure CNI Overlay to minimize VNet IP consumption."
  type        = string
  default     = "10.244.0.0/16"
}

variable "aks_service_cidr" {
  description = "Kubernetes service CIDR (must not overlap with VNet or pod CIDR)."
  type        = string
  default     = "10.245.0.0/16"
}

variable "aks_dns_service_ip" {
  description = "CoreDNS service IP inside aks_service_cidr."
  type        = string
  default     = "10.245.0.10"
}

variable "private_cluster_enabled" {
  description = "Enable private AKS API server endpoint for CIS-hardened network isolation."
  type        = bool
  default     = true
}

variable "authorized_ip_ranges" {
  description = "Authorized IP CIDR ranges for AKS API server when private_cluster_enabled is false."
  type        = list(string)
  default     = []
}

variable "waf_mode" {
  description = "WAF policy mode on Application Gateway for Containers (Prevention or Detection)."
  type        = string
  default     = "Prevention"

  validation {
    condition     = contains(["Prevention", "Detection"], var.waf_mode)
    error_message = "waf_mode must be Prevention or Detection."
  }
}

variable "allowed_egress_cidrs" {
  description = "Optional explicit egress CIDRs allowed by default-deny network policies for approved external endpoints."
  type        = list(string)
  default     = []
}

# =============================================================================
# Kubernetes, Certificates & Workload Sizing Overrides
# =============================================================================

variable "kubernetes_version" {
  description = "Approved AKS Kubernetes minor/patch version."
  type        = string
  default     = "1.31"
}

variable "system_pool_vm_size" {
  description = "VM SKU for the mandatory 2-node system pool."
  type        = string
  default     = "Standard_D2ds_v5"
}

variable "worker_pool_skus" {
  description = "VM SKUs mapped to Small (4vCPU/8GB), Medium (8vCPU/16GB), and Big (16vCPU/32GB)."
  type = object({
    Small  = string
    Medium = string
    Big    = string
  })
  default = {
    Small  = "Standard_F4s_v2"
    Medium = "Standard_F8s_v2"
    Big    = "Standard_F16s_v2"
  }
}

variable "cert_manager_acme_email" {
  description = "Contact email registered with the approved ACME/PKI certificate issuer."
  type        = string
}

variable "cert_manager_acme_server" {
  description = "Approved ACME server URL (or internal enterprise CA ACME endpoint)."
  type        = string
  default     = "https://acme-v02.api.letsencrypt.org/directory"
}

# =============================================================================
# Shared Central Platform Integrations (Log Analytics, Grafana, Argo CD, PIM)
# =============================================================================

variable "central_log_analytics_workspace_id" {
  description = "Resource ID of the central platform Log Analytics Workspace."
  type        = string
}

variable "central_managed_grafana_id" {
  description = "Resource ID of the central Azure Managed Grafana instance."
  type        = string
}

variable "central_managed_grafana_endpoint" {
  description = "Endpoint URL of the central Azure Managed Grafana instance."
  type        = string
}

variable "central_monitor_workspace_id" {
  description = "Optional resource ID of the central Azure Monitor Workspace (Managed Prometheus)."
  type        = string
  default     = null
}

variable "central_argocd_instances" {
  description = "Central Argo CD instance metadata per environment (one Argo CD per Dev, Test, Acc, Prod)."
  type = map(object({
    url             = string
    namespace       = string
    server_sa_group = optional(string, "")
  }))
  default = {
    dev = {
      url       = "https://argocd.dev.platform.internal"
      namespace = "argocd"
    }
    test = {
      url       = "https://argocd.test.platform.internal"
      namespace = "argocd"
    }
    acc = {
      url       = "https://argocd.acc.platform.internal"
      namespace = "argocd"
    }
    prod = {
      url       = "https://argocd.prod.platform.internal"
      namespace = "argocd"
    }
  }
}

variable "pim_groups" {
  description = "Entra ID group object IDs bound to Azure PIM eligible roles and least-privilege access."
  type = object({
    platform_admins_group_id  = string
    run_operators_group_id    = string
    db_admins_group_id        = string
    security_readers_group_id = string
    app_team_group_id         = string
  })
}

variable "pim_eligibility_duration_days" {
  description = "Maximum duration in days for PIM eligible role assignments."
  type        = number
  default     = 365
}

variable "aks_backup_enabled" {
  description = "Enable Azure Backup for AKS cluster configuration and operational resources (does not define app-data RPO)."
  type        = bool
  default     = true
}

variable "cis_benchmark" {
  description = "Identified CIS benchmark name, version, and Azure Policy initiative ID for compliance baseline."
  type = object({
    benchmark_name    = string
    benchmark_version = string
    policy_set_id     = string
    enforcement_mode  = string
  })
  default = {
    benchmark_name    = "CIS Microsoft Azure Foundations & AKS Benchmark"
    benchmark_version = "Azure v2.1.0 / AKS v1.5.0"
    policy_set_id     = "/providers/Microsoft.Authorization/policySetDefinitions/a8640138-9b0a-4a28-b8cb-1666c838647d"
    enforcement_mode  = "Default"
  }
}

# =============================================================================
# Database Specific Settings
# =============================================================================

variable "postgresql_version" {
  description = "PostgreSQL Flexible Server major version."
  type        = string
  default     = "16"
}

variable "postgresql_storage_mb" {
  description = "Initial storage allocation in MB for PostgreSQL Flexible Server."
  type        = number
  default     = 65536
}

variable "gold_db_retention_days" {
  description = "Database backup retention in days for Gold service level (pending final retention definition; default 35 days PITR)."
  type        = number
  default     = 35

  validation {
    condition     = var.gold_db_retention_days >= 7 && var.gold_db_retention_days <= 35
    error_message = "gold_db_retention_days must be between 7 and 35 days for Azure PITR."
  }
}

variable "alert_action_group_id" {
  description = "Resource ID of the central RUN Azure Monitor Action Group for actionable alerts."
  type        = string
}
