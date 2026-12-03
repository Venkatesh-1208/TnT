# =============================================================================
# Workload Identities for External Secrets Operator & cert-manager
# =============================================================================

resource "azurerm_user_assigned_identity" "eso" {
  name                = "id-eso-${var.app_env_slug}"
  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = var.tags
}

resource "azurerm_federated_identity_credential" "eso" {
  name                = "fic-eso-${var.app_env_slug}"
  resource_group_name = var.resource_group_name
  parent_id           = azurerm_user_assigned_identity.eso.id
  audience            = ["api://AzureADTokenExchange"]
  issuer              = var.aks_oidc_issuer_url
  subject             = "system:serviceaccount:external-secrets:external-secrets-sa"
}

resource "azurerm_role_assignment" "eso_kv_secrets_user" {
  scope                = var.key_vault_id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_user_assigned_identity.eso.principal_id
}

resource "azurerm_user_assigned_identity" "cert_manager" {
  name                = "id-certmgr-${var.app_env_slug}"
  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = var.tags
}

resource "azurerm_federated_identity_credential" "cert_manager" {
  name                = "fic-certmgr-${var.app_env_slug}"
  resource_group_name = var.resource_group_name
  parent_id           = azurerm_user_assigned_identity.cert_manager.id
  audience            = ["api://AzureADTokenExchange"]
  issuer              = var.aks_oidc_issuer_url
  subject             = "system:serviceaccount:cert-manager:cert-manager"
}

# =============================================================================
# Application Namespace with CIS Pod Security Admission (Restricted)
# =============================================================================

resource "kubernetes_namespace_v1" "app" {
  metadata {
    name = var.app_namespace
    labels = {
      "app.kubernetes.io/part-of"                  = var.application
      "platform.internal/environment"              = var.environment
      "platform.internal/workload-placement"       = "worker-only"
      "platform.internal/persistence-model"        = "stateless"
      "pod-security.kubernetes.io/enforce"         = "restricted"
      "pod-security.kubernetes.io/enforce-version" = "latest"
      "pod-security.kubernetes.io/audit"           = "restricted"
      "pod-security.kubernetes.io/warn"            = "restricted"
    }
  }
}

# =============================================================================
# Core Platform Add-ons (cert-manager, External Secrets Operator, ALB Controller)
# =============================================================================

resource "helm_release" "cert_manager" {
  name             = "cert-manager"
  repository       = "https://charts.jetstack.io"
  chart            = "cert-manager"
  version          = "1.16.2"
  namespace        = "cert-manager"
  create_namespace = true
  wait             = true
  timeout          = 600

  values = [
    yamlencode({
      crds = {
        enabled = true
      }
      podLabels = {
        "azure.workload.identity/use" = "true"
      }
      serviceAccount = {
        labels = {
          "azure.workload.identity/use" = "true"
        }
        annotations = {
          "azure.workload.identity/client-id" = azurerm_user_assigned_identity.cert_manager.client_id
        }
      }
    })
  ]
}

resource "helm_release" "external_secrets" {
  name             = "external-secrets"
  repository       = "https://charts.external-secrets.io"
  chart            = "external-secrets"
  version          = "0.11.0"
  namespace        = "external-secrets"
  create_namespace = true
  wait             = true
  timeout          = 600

  values = [
    yamlencode({
      installCRDs = true
      serviceAccount = {
        name = "external-secrets-sa"
        labels = {
          "azure.workload.identity/use" = "true"
        }
        annotations = {
          "azure.workload.identity/client-id" = azurerm_user_assigned_identity.eso.client_id
        }
      }
      podLabels = {
        "azure.workload.identity/use" = "true"
      }
    })
  ]
}

resource "helm_release" "alb_controller" {
  name             = "alb-controller"
  repository       = "oci://mcr.microsoft.com/application-lb/charts"
  chart            = "alb-controller"
  version          = "1.4.12"
  namespace        = "azure-alb-system"
  create_namespace = true
  wait             = true
  timeout          = 600

  values = [
    yamlencode({
      albController = {
        namespace = "azure-alb-system"
        podIdentity = {
          clientID = var.alb_controller_identity_client_id
        }
      }
    })
  ]
}

# =============================================================================
# Baseline Security, Network Policies, Workload Isolation, Stores & Gateway
# =============================================================================

resource "helm_release" "platform_baseline" {
  name      = "platform-baseline"
  chart     = "${path.module}/charts/platform-baseline"
  namespace = kubernetes_namespace_v1.app.metadata[0].name
  wait      = true
  timeout   = 300

  values = [
    yamlencode({
      application               = var.application
      environment               = var.environment
      appNamespace              = var.app_namespace
      dnsName                   = var.dns_name
      keyVaultUri               = var.key_vault_uri
      albId                     = var.alb_id
      albFrontendName           = var.alb_frontend_name
      wafSecurityPolicyName     = var.waf_security_policy_name
      certManagerAcmeEmail      = var.cert_manager_acme_email
      certManagerAcmeServer     = var.cert_manager_acme_server
      databaseType              = var.database_type
      postgresqlSubnetCidr      = var.postgresql_subnet_cidr
      privateEndpointSubnetCidr = var.private_endpoint_subnet_cidr
      allowedEgressCidrs        = var.allowed_egress_cidrs
    })
  ]

  depends_on = [
    helm_release.cert_manager,
    helm_release.external_secrets,
    helm_release.alb_controller,
    azurerm_federated_identity_credential.eso,
    azurerm_role_assignment.eso_kv_secrets_user,
    azurerm_federated_identity_credential.cert_manager,
  ]
}
