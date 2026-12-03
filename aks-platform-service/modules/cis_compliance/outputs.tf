output "cis_policy_assignment_id" {
  value = azurerm_resource_group_policy_assignment.cis_baseline.id
}

output "k8s_pod_security_assignment_id" {
  value = azurerm_resource_group_policy_assignment.k8s_pod_security_baseline.id
}
