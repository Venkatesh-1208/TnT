# Standardized Secure Azure Kubernetes Application Platform Service (TnT)

Reusable Terraform template and operational package implementing the Standardized Secure Azure Kubernetes Application Platform Service.

## Architecture & Modules
- **Root Template**: [main.tf](main.tf), [variables.tf](variables.tf), [locals.tf](locals.tf), [outputs.tf](outputs.tf)
- **Service Request Schema**: [service-request.schema.json](schemas/service-request.schema.json)
- **Modules**:
  - [modules/network](modules/network/main.tf): VNet, delegated AGC/PostgreSQL subnets, Private Endpoint subnet, default-deny NSGs, Private DNS Zones.
  - [modules/app_gateway_containers](modules/app_gateway_containers/main.tf): Application Gateway for Containers with WAF (`Prevention` mode, OWASP DRS 2.1 + Bot Manager) and ALB Controller Workload Identity.
  - [modules/key_vault](modules/key_vault/main.tf): Private-only Key Vault with RBAC, purge protection, 90d soft-delete, Private Endpoint, and central diagnostics.
  - [modules/aks](modules/aks/main.tf): AKS with mandatory 2-node `system` pool (`CriticalAddonsOnly`), workload-sized `worker` pool (`Small`/`Medium`/`Big`), Azure CNI Overlay + Cilium, Entra ID RBAC, Azure Policy, Defender, OMS, and Azure Backup for cluster resources.
  - [modules/k8s_platform](modules/k8s_platform/main.tf): Helm releases (`cert-manager`, `external-secrets`, `alb-controller`) + baseline chart enforcing default-deny `NetworkPolicy`, worker-only & stateless `ValidatingAdmissionPolicy`, `ClusterSecretStore`, `ClusterIssuer`, and `Gateway`.
  - [modules/database_postgresql](modules/database_postgresql/main.tf) & [modules/database_mssql](modules/database_mssql/main.tf): Conditional managed DBs with SLA-driven RPO/retention/HA/failover and Key Vault secret seeding.
  - [modules/argocd_onboarding](modules/argocd_onboarding/main.tf): Least-privilege `AppProject`, `Application`, and Entra-authenticated cluster secret for environment-scoped central Argo CD (`dev`, `test`, `acc`, `prod`).
  - [modules/monitoring](modules/monitoring/main.tf): Central Log Analytics alerts, Managed Grafana RBAC, and team dashboard JSON.
  - [modules/iam_pim](modules/iam_pim/main.tf): Azure PIM eligible role assignments and least-privilege separation of duties.
  - [modules/cis_compliance](modules/cis_compliance/main.tf): CIS benchmark & Kubernetes Pod Security Baseline Azure Policy assignments.
- **Documentation**:
  - [Formal Service Description](docs/service-description.md)
  - [RUN Handover & Runbooks](docs/run-handover.md)
  - [CIS & NIS2 Compliance Mapping](docs/cis-nis2-compliance.md)
  - [Security Exception Register Template](docs/exception-register-template.md)

## Quick Start
```powershell
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
terraform plan -var-file="examples/test-medium-postgresql.tfvars"
```
