variable "app_env_slug" {
  type = string
}

variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "kubernetes_version" {
  type = string
}

variable "system_pool_vm_size" {
  type = string
}

variable "worker_node_count" {
  type = number
}

variable "worker_vm_size" {
  type = string
}

variable "aks_subnet_id" {
  type = string
}

variable "pod_cidr" {
  type = string
}

variable "service_cidr" {
  type = string
}

variable "dns_service_ip" {
  type = string
}

variable "private_cluster_enabled" {
  type = bool
}

variable "authorized_ip_ranges" {
  type = list(string)
}

variable "admin_group_object_ids" {
  type = list(string)
}

variable "central_log_analytics_workspace_id" {
  type = string
}

variable "central_monitor_workspace_id" {
  type    = string
  default = null
}

variable "aks_backup_enabled" {
  type = bool
}

variable "aks_backup_retention_days" {
  type = number
}

variable "snapshot_resource_group_id" {
  type    = string
  default = null
}

variable "snapshot_resource_group_name" {
  type    = string
  default = null
}

variable "app_namespace" {
  type = string
}

variable "tags" {
  type = map(string)
}
