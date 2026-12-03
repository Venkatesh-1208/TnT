# Assign the identified CIS Benchmark Azure Policy Initiative to the platform Resource Group
resource "azurerm_resource_group_policy_assignment" "cis_baseline" {
  name                 = substr("cis-${var.app_env_slug}", 0, 24)
  resource_group_id    = var.resource_group_id
  policy_definition_id = var.policy_set_id
  display_name         = "${var.benchmark_name} (${var.benchmark_version})"
  description          = "Automated CIS compliance assessment for ${var.app_env_slug}."
  enforce              = var.enforcement_mode == "Default"

  metadata = jsonencode({
    benchmarkName    = var.benchmark_name
    benchmarkVersion = var.benchmark_version
  })

  non_compliance_message {
    content = "Resource violates ${var.benchmark_name} (${var.benchmark_version}). Remediate or log an approved security exception."
  }
}

# Assign Kubernetes Cluster Pod Security Baseline Standards (Linux) via Azure Policy for AKS
resource "azurerm_resource_group_policy_assignment" "k8s_pod_security_baseline" {
  name                 = substr("k8s-sec-${var.app_env_slug}", 0, 24)
  resource_group_id    = var.resource_group_id
  policy_definition_id = "/providers/Microsoft.Authorization/policySetDefinitions/42b8ef37-b724-4e24-bbc8-7a7708edfe00"
  display_name         = "Kubernetes cluster pod security baseline standards for Linux-based workloads"
  description          = "Enforces CIS-aligned Kubernetes pod security controls via Azure Policy / Gatekeeper."
  enforce              = true

  non_compliance_message {
    content = "Kubernetes workload violates CIS-aligned Pod Security Baseline Standards."
  }
}
