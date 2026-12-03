variable "app_env_slug" {
  type = string
}

variable "application" {
  type = string
}

variable "environment" {
  type = string
}

variable "location" {
  type = string
}

variable "secondary_location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "sku_name" {
  type = string
}

variable "private_endpoint_subnet_id" {
  type = string
}

variable "private_dns_zone_id" {
  type = string
}

variable "short_term_retention_days" {
  type = number
}

variable "backup_interval_in_hours" {
  type = number
}

variable "geo_backup_enabled" {
  type = bool
}

variable "zone_redundant" {
  type = bool
}

variable "enable_failover_group" {
  type = bool
}

variable "key_vault_id" {
  type = string
}

variable "aad_admin_group_object_id" {
  type = string
}

variable "central_log_analytics_workspace_id" {
  type = string
}

variable "tags" {
  type = map(string)
}
