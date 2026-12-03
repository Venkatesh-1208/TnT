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

variable "central_log_analytics_workspace_id" {
  type = string
}

variable "central_managed_grafana_id" {
  type = string
}

variable "central_managed_grafana_endpoint" {
  type = string
}

variable "aks_cluster_id" {
  type = string
}

variable "alb_id" {
  type = string
}

variable "database_type" {
  type = string
}

variable "postgresql_server_id" {
  type    = string
  default = null
}

variable "mssql_database_id" {
  type    = string
  default = null
}

variable "action_group_id" {
  type = string
}

variable "app_team_group_id" {
  type = string
}

variable "run_operators_group_id" {
  type = string
}

variable "tags" {
  type = map(string)
}
