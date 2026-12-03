variable "resource_group_id" {
  type = string
}

variable "aks_cluster_id" {
  type = string
}

variable "key_vault_id" {
  type = string
}

variable "database_type" {
  type = string
}

variable "postgresql_server_id" {
  type    = string
  default = null
}

variable "mssql_server_id" {
  type    = string
  default = null
}

variable "pim_groups" {
  type = object({
    platform_admins_group_id  = string
    run_operators_group_id    = string
    db_admins_group_id        = string
    security_readers_group_id = string
    app_team_group_id         = string
  })
}

variable "pim_eligibility_duration_days" {
  type = number
}
