output "pim_assignment_ids" {
  value = {
    platform_rg_contributor = azurerm_pim_eligible_role_assignment.platform_admins_rg_contributor.id
    platform_aks_admin      = azurerm_pim_eligible_role_assignment.platform_admins_aks_admin.id
    platform_kv_admin       = azurerm_pim_eligible_role_assignment.platform_admins_kv_admin.id
    run_aks_admin           = azurerm_pim_eligible_role_assignment.run_operators_aks_admin.id
  }
}
