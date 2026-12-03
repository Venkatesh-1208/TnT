data "azurerm_resource_group" "this" {
  name = var.resource_group_name
}

# =============================================================================
# Web Application Firewall (WAF) Policy
# =============================================================================

resource "azurerm_web_application_firewall_policy" "this" {
  name                = "waf-${var.app_env_slug}"
  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = var.tags

  policy_settings {
    enabled                     = true
    mode                        = var.waf_mode
    request_body_check          = true
    file_upload_limit_in_mb     = 100
    max_request_body_size_in_kb = 128
  }

  managed_rules {
    managed_rule_set {
      type    = "Microsoft_DefaultRuleSet"
      version = "2.1"
    }
    managed_rule_set {
      type    = "Microsoft_BotManagerRuleSet"
      version = "1.0"
    }
  }
}

# =============================================================================
# Application Gateway for Containers (ALB Traffic Controller)
# =============================================================================

resource "azurerm_application_load_balancer" "this" {
  name                = "agc-${var.app_env_slug}"
  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = var.tags
}

resource "azurerm_application_load_balancer_subnet_association" "this" {
  name                         = "agc-subnet-assoc"
  application_load_balancer_id = azurerm_application_load_balancer.this.id
  subnet_id                    = var.agc_subnet_id
}

resource "azurerm_application_load_balancer_frontend" "this" {
  name                         = "agc-frontend"
  application_load_balancer_id = azurerm_application_load_balancer.this.id
  tags                         = var.tags
}

resource "azurerm_application_load_balancer_security_policy" "waf" {
  name                               = "agc-waf-policy"
  application_load_balancer_id       = azurerm_application_load_balancer.this.id
  location                           = var.location
  web_application_firewall_policy_id = azurerm_web_application_firewall_policy.this.id
  tags                               = var.tags
}

# =============================================================================
# Workload Identity for ALB Controller on AKS
# =============================================================================

resource "azurerm_user_assigned_identity" "alb_controller" {
  name                = "id-alb-${var.app_env_slug}"
  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = var.tags
}

resource "azurerm_federated_identity_credential" "alb_controller" {
  name                = "fic-alb-controller"
  resource_group_name = var.resource_group_name
  parent_id           = azurerm_user_assigned_identity.alb_controller.id
  audience            = ["api://AzureADTokenExchange"]
  issuer              = var.aks_oidc_issuer_url
  subject             = "system:serviceaccount:azure-alb-system:alb-controller-sa"
}

resource "azurerm_role_assignment" "alb_config_manager" {
  scope                = data.azurerm_resource_group.this.id
  role_definition_name = "AppGw for Containers Configuration Manager"
  principal_id         = azurerm_user_assigned_identity.alb_controller.principal_id
}

resource "azurerm_role_assignment" "alb_subnet_network_contributor" {
  scope                = var.agc_subnet_id
  role_definition_name = "Network Contributor"
  principal_id         = azurerm_user_assigned_identity.alb_controller.principal_id
}

resource "azurerm_role_assignment" "alb_rg_reader" {
  scope                = data.azurerm_resource_group.this.id
  role_definition_name = "Reader"
  principal_id         = azurerm_user_assigned_identity.alb_controller.principal_id
}

# =============================================================================
# Diagnostics -> Central Log Analytics
# =============================================================================

resource "azurerm_monitor_diagnostic_setting" "agc" {
  name                       = "diag-agc-${var.app_env_slug}"
  target_resource_id         = azurerm_application_load_balancer.this.id
  log_analytics_workspace_id = var.central_log_analytics_workspace_id

  enabled_log {
    category_group = "allLogs"
  }

  enabled_metric {
    category = "AllMetrics"
  }
}
