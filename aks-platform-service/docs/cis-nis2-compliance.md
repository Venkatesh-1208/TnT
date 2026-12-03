# CIS Compliance Baseline & NIS2 Control Mapping

## 1. Identified Compliance Benchmarks
- **Cloud & Infrastructure Baseline**: CIS Microsoft Azure Foundations Benchmark `v2.1.0`
- **Kubernetes Baseline**: CIS Azure Kubernetes Service (AKS) Benchmark `v1.5.0`
- **Enforcement Mechanism**: Azure Policy Initiatives assigned via `modules/cis_compliance` + Kubernetes `ValidatingAdmissionPolicy` & `PodSecurity` (`restricted`) in `modules/k8s_platform`.

## 2. Control Implementation & NIS2 Mapping

| Control Area | CIS Control / Alignment | NIS2 Article / Requirement | Automated Implementation in Template |
| :--- | :--- | :--- | :--- |
| Identity & Privileged Access | CIS Azure 1.x / CIS AKS 5.1 | Art. 21(2)(i) Access control & MFA | `local_account_disabled = true`, Entra ID RBAC, Azure PIM eligible roles (`modules/iam_pim`), Workload Identity (no static secrets) |
| Network Segmentation | CIS Azure 6.x / CIS AKS 5.3 | Art. 21(2)(a)/(e) Risk & network security | Dedicated subnets, NSGs (`modules/network`), Cilium default-deny `NetworkPolicy`, private endpoints on KV & SQL, private subnet on PG |
| Ingress Protection | CIS Azure WAF controls | Art. 21(2)(e) System security | Application Gateway for Containers with WAF `Prevention` mode (`Microsoft_DefaultRuleSet 2.1`, `BotManager 1.0`) |
| Secrets & Encryption | CIS Azure 8.x / CIS AKS 5.4 | Art. 21(2)(h) Cryptography | Key Vault private-only, purge protection, 90d soft-delete, ESO sync, TLS 1.2+ enforced on DBs and ingress |
| Workload Hardening | CIS AKS 5.2 (Pod Security) | Art. 21(2)(a) Security baseline | `pod-security.kubernetes.io/enforce: restricted`, worker-only `ValidatingAdmissionPolicy`, no `hostPath`/PVC |
| Logging & Monitoring | CIS Azure 5.x / CIS AKS 3.x | Art. 21(2)(b) Incident detection | AKS audit logs, AGC/WAF logs, KV audit logs, DB audit logs routed to Central Log Analytics + alerts + Grafana |
| Backup & Continuity | CIS Resilience Alignment | Art. 21(2)(c) Business continuity | SLA-driven DB backups/HA/failover + AKS configuration backup (`modules/aks`), GitOps redeployment via Argo CD |

## 3. Non-Applicable Controls & Deviations
- **CIS AKS Node-level SSH / Local Admin controls**: Marked **Not Applicable** or mitigated because AKS uses managed Azure Linux nodes with Entra ID RBAC and no SSH exposure.
- **Any deviation** (e.g., temporary non-private cluster API in `dev` or an approved PVC exception) must be logged in [exception-register-template.md](exception-register-template.md) with risk assessment, compensating controls, owner, and review date.
