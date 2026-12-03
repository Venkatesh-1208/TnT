output "alb_id" {
  value = azurerm_application_load_balancer.this.id
}

output "alb_frontend_name" {
  value = azurerm_application_load_balancer_frontend.this.name
}

output "frontend_fqdn" {
  value = azurerm_application_load_balancer_frontend.this.fully_qualified_domain_name
}

output "security_policy_name" {
  value = azurerm_application_load_balancer_security_policy.waf.name
}

output "waf_policy_id" {
  value = azurerm_web_application_firewall_policy.this.id
}

output "alb_identity_client_id" {
  value = azurerm_user_assigned_identity.alb_controller.client_id
}
