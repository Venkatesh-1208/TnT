variable "app_env_slug" {
  type = string
}

variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "agc_subnet_id" {
  type = string
}

variable "waf_mode" {
  type = string
}

variable "aks_oidc_issuer_url" {
  type = string
}

variable "central_log_analytics_workspace_id" {
  type = string
}

variable "tags" {
  type = map(string)
}
