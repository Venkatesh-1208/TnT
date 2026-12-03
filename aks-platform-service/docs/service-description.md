# Service Description: Standardized Secure Azure Kubernetes Application Platform Service

## 1. Service Purpose & Scope
This service provides application teams with a standardized, secure, compliant, observable, and operationally supported **Azure Kubernetes Service (AKS)** application platform provisioned from minimal service-request inputs.

### Mandatory Request Inputs
Validated by [service-request.schema.json](../schemas/service-request.schema.json) and root `variables.tf`:
- **Application**: Mandatory identifier (`2-20` lowercase chars)
- **Environment**: `dev`, `test`, `acc`, or `prod` (mapped 1:1 to central Argo CD per environment)
- **Git repository**: Authorized GitOps repository URL
- **DNS name**: FQDN routed via Application Gateway for Containers (may be temporary)
- **Workload size**: `Small`, `Medium`, `Big`
- **Service level**: `Bronze`, `Silver`, `Gold`
- **Database**: `None`, `PostgreSQL PaaS`, or `Azure SQL`

## 2. Workload Size Profiles
Every cluster provisions a **dedicated 2-node system pool** (`CriticalAddonsOnly=true:NoSchedule`) plus a separate worker pool:

| Size | Worker Nodes | vCPU / Node | Memory / Node | Default Azure VM SKU |
| :--- | :---: | :---: | :---: | :--- |
| **Small** | 2 | 4 vCPU | 8 GB | `Standard_F4s_v2` |
| **Medium** | 3 | 8 vCPU | 16 GB | `Standard_F8s_v2` |
| **Big** | 3 | 16 vCPU | 32 GB | `Standard_F16s_v2` |

Application scheduling on system nodes is blocked by **both** system-pool taints and Kubernetes `ValidatingAdmissionPolicy` rules requiring `nodeSelector["nodepool"] == "worker"`.

## 3. Service Levels, RPO & RTO Model
**Critical Architectural Boundary:**
- Kubernetes workloads **must be stateless** (or externally persisted).
- **RPO commitments apply ONLY to the selected external managed database** (`PostgreSQL PaaS` or `Azure SQL`).
- If `database = "None"`, **no application-data RPO is provided**.
- In-cluster persistent volumes (`PersistentVolumeClaim`, `hostPath`) are **prohibited** by `ValidatingAdmissionPolicy` unless an approved exception is recorded.

| Service Level | Database RPO | Service RTO | Database Retention |
| :--- | :--- | :--- | :--- |
| **Bronze** | Max 24 hours | Max 4 hours | Max 15 days (prod) / 8 days (non-prod) *(2-month cap definition pending confirmation)* |
| **Silver** | Max 24 hours | Max 4 hours | Max 15 days (prod) / 8 days (non-prod) *(Geo-redundant & Zone-Redundant HA enabled)* |
| **Gold** | Max 15 minutes | Max 4 hours | Configurable PITR (default 35 days; pending final retention confirmation) + Zone/Geo Failover |

## 4. Recovery Design Separation
1. **Application Data Recovery**: Restored from Azure PostgreSQL Flexible Server or Azure SQL backups/failover groups within the committed RPO.
2. **Kubernetes Platform Recovery**: Rebuilt cleanly from this Terraform template (`rg-aks-<app>-<env>`), supported by Azure Backup for AKS cluster configuration resources (non-authoritative for app data).
3. **Application Deployment Recovery**: Redeployed automatically from the authorized Git repository through the environment's central Argo CD instance.
4. **Secret Recovery**: Synchronized from Azure Key Vault (soft-delete 90d, purge protection enabled) via External Secrets Operator.

## 5. Security, Networking & Compliance Architecture
- **Overlay Networking**: Azure CNI Overlay (`network_plugin_mode = "overlay"`) powered by **Cilium** (`network_data_plane = "cilium"`).
- **Default-Deny Network Policies**: Ingress & Egress denied by default in the application namespace, with explicit tested exceptions for CoreDNS (`53`), AGC ingress, Key Vault/Private Endpoints (`443`), and the selected DB port (`5432` or `1433`).
- **Ingress & WAF**: Azure Application Gateway for Containers (`Microsoft.ServiceNetworking/trafficControllers`) with WAF in `Prevention` mode (`Microsoft_DefaultRuleSet 2.1` + `Microsoft_BotManagerRuleSet 1.0`).
- **Private Connectivity**: Key Vault and Azure SQL use Private Endpoints + Private DNS; PostgreSQL Flexible Server uses a delegated private subnet + Private DNS. Public network access is disabled on Key Vault and databases.
- **Certificates & Secrets**: `cert-manager` + `External Secrets Operator` using Entra ID Workload Identity (no static credentials).
- **Privileged Access**: Local AKS accounts disabled; Entra ID RBAC + Azure PIM eligible assignments.
- **Compliance**: Automated Azure Policy assignments for CIS Microsoft Azure & AKS Benchmarks + Pod Security Admission (`restricted`).
