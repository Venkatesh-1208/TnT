variable "app_env_slug" {
  type = string
}

variable "application" {
  type = string
}

variable "environment" {
  type = string
}

variable "app_namespace" {
  type = string
}

variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "dns_name" {
  type = string
}

variable "aks_oidc_issuer_url" {
  type = string
}

variable "key_vault_id" {
  type = string
}

variable "key_vault_uri" {
  type = string
}

variable "alb_controller_identity_client_id" {
  type = string
}

variable "alb_id" {
  type = string
}

variable "alb_frontend_name" {
  type = string
}

variable "waf_security_policy_name" {
  type = string
}

variable "cert_manager_acme_email" {
  type = string
}

variable "cert_manager_acme_server" {
  type = string
}

variable "database_type" {
  type = string
}

variable "allowed_egress_cidrs" {
  type = list(string)
}

variable "postgresql_subnet_cidr" {
  type = string
}

variable "private_endpoint_subnet_cidr" {
  type = string
}

variable "tags" {
  type = map(string)
}
