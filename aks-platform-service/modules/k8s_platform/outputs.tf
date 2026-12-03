output "app_namespace" {
  value = kubernetes_namespace_v1.app.metadata[0].name
}

output "eso_identity_client_id" {
  value = azurerm_user_assigned_identity.eso.client_id
}

output "cert_manager_identity_client_id" {
  value = azurerm_user_assigned_identity.cert_manager.client_id
}

output "cluster_secret_store_name" {
  value = "azure-keyvault-${var.app_env_slug}"
}

output "cluster_issuer_name" {
  value = "platform-acme-issuer"
}
