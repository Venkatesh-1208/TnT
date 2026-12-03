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

variable "resource_group_name" {
  type = string
}

variable "postgresql_version" {
  type = string
}

variable "sku_name" {
  type = string
}

variable "storage_mb" {
  type = number
}

variable "delegated_subnet_id" {
  type = string
}

variable "private_dns_zone_id" {
  type = string
}

variable "backup_retention_days" {
  type = number
}

variable "geo_redundant_backup_enabled" {
  type = bool
}

variable "zone_redundant_ha_enabled" {
  type = bool
}

variable "key_vault_id" {
  type = string
}

variable "aad_admin_group_object_id" {
  type = string
}

variable "tenant_id" {
  type = string
}

variable "central_log_analytics_workspace_id" {
  type = string
}

variable "tags" {
  type = map(string)
}
