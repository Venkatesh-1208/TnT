# RUN Handover & Operational Runbooks

## 1. Handover Checklist & Operational Acceptance
| Artifact | Location / Owner | Verification Status |
| :--- | :--- | :--- |
| Formal Service Description | [service-description.md](service-description.md) | Included |
| Service Request Schema | [service-request.schema.json](../schemas/service-request.schema.json) | Included |
| Infrastructure Template | Root Terraform + `modules/*` | Included |
| Monitoring & Grafana Dashboard | `modules/monitoring/dashboards/app-platform-dashboard.json` | Included |
| CIS & NIS2 Compliance Mapping | [cis-nis2-compliance.md](cis-nis2-compliance.md) | Included |
| Security Exception Register | [exception-register-template.md](exception-register-template.md) | Included |

## 2. Responsibility Matrix (RACI)
| Activity | Application Team | Platform Engineering | Database Team | Security / IAM | RUN Operations |
| :--- | :---: | :---: | :---: | :---: | :---: |
| Service Request & Stateless App Design | **R/A** | C | C | C | I |
| Terraform Infra Provisioning & Upgrades | I | **R/A** | C | C | C |
| Argo CD Central Platform & Resync | C | **A** | I | I | **R** |
| Database Backup & RPO Restore Testing | I | C | **A** | I | **R** |
| PIM Activation & Access Audits | I | C | C | **A** | **R** |
| L1/L2 Incident Response & Escalation | C | C (L3) | C (L3) | C (SecOps) | **R/A** |

## 3. Core Operational Runbooks

### 3.1 Platform Rebuild Procedure (4-Hour RTO Target)
1. Activate `Contributor` and `AKS RBAC Cluster Admin` via **Azure PIM** for the target Resource Group.
2. Verify Terraform remote state and execute `terraform plan -var-file=<env>.tfvars` followed by `terraform apply`.
3. Validate AKS health: confirm `system` pool has 2 nodes (`CriticalAddonsOnly`) and `worker` pool matches the requested size (`Small`/`Medium`/`Big`).
4. Confirm `cert-manager`, `external-secrets`, and `alb-controller` pods are `Running` and `ClusterSecretStore` / `ClusterIssuer` report `Ready=True`.
5. (Optional operational config restore) Trigger Azure Backup for AKS restore into the rebuilt cluster if non-Git operational metadata is required.

### 3.2 Central Argo CD Resynchronization & Recovery
1. Apply the generated `cluster_registration_secret`, `AppProject`, and `Application` YAML (from `terraform output -json argocd_onboarding_manifests`) to the environment's central Argo CD (`dev`, `test`, `acc`, or `prod`).
2. Verify `argocd app sync <app>-<env>` completes cleanly and workloads schedule exclusively on `nodepool=worker`.
3. **Break-glass**: If central Argo CD is temporarily unavailable during an incident, RUN activates PIM `AKS RBAC Cluster Admin` and deploys signed manifests directly from the authorized Git tag, then reconciles drift once Argo CD is restored.

### 3.3 Database Backup & Restore Procedures
- **PostgreSQL PaaS**:
  - Verify automated backup status and WAL archiving in Azure Portal / Log Analytics (`AzureDiagnostics`).
  - Restore via Point-in-Time Restore (`az postgres flexible-server restore --source-server psql-<app>-<env> --restore-time <timestamp>`) to validate RPO (<=24h Bronze/Silver, <=15m Gold).
- **Azure SQL**:
  - Verify PITR and geo-replication / Failover Group (`fog-<app>-<env>`) sync state.
  - For Gold failover: initiate failover (`az sql failover-group set-primary`) or PITR restore (`az sql db restore`) and confirm connection via Private Endpoint + Key Vault secret.

### 3.4 Key Vault & Secret Recovery
- Key Vault enforces **90-day soft delete** and **purge protection**.
- If a secret is accidentally deleted, recover via `az keyvault secret recover --vault-name <kv> --name <secret>`.
- Verify External Secrets Operator re-synchronizes Kubernetes `Secret` objects within the refresh interval.

### 3.5 Certificate Management (`cert-manager`)
- Inspect `Certificate` and `CertificateRequest` in `<app>-<env>` namespace (`kubectl describe certificate -n <app>-<env>`).
- Confirm AGC Gateway HTTP-01/TLS termination and DNS CNAME pointing `dns_name` to `app_gateway_fqdn`.

### 3.6 Azure PIM Access & Incident Escalation
- **PIM Activation**: All privileged admin roles (`Contributor`, `AKS RBAC Cluster Admin`, `Key Vault Administrator`, DB `Contributor`) are eligible-only and require ticket justification + MFA on activation. All activations are audited in central Log Analytics.
- **Escalation Path**: RUN L1/L2 -> Platform Engineering L3 (AKS/Network/AGC) or Database Platform L3 -> Security Engineering (WAF/CIS/NIS2 incidents).

### 3.7 Known Limitations
- In-cluster persistent storage (`PVC`, `hostPath`) is blocked by `ValidatingAdmissionPolicy`.
- Retention interpretation (`2 months` vs `max 15 days prod / 8 days non-prod`) and Gold retention duration require final governance sign-off prior to catalogue GA.
- Central Argo CD, Log Analytics, and Managed Grafana must already exist as shared platform dependencies.
