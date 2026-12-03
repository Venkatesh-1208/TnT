variable "application" {
  type = string
}

variable "environment" {
  type = string
}

variable "app_namespace" {
  type = string
}

variable "git_repository" {
  type = string
}

variable "gitops_target_revision" {
  type = string
}

variable "gitops_path" {
  type = string
}

variable "authorized_prefixes" {
  type = list(string)
}

variable "argocd_url" {
  type = string
}

variable "argocd_namespace" {
  type = string
}

variable "aks_cluster_name" {
  type = string
}

variable "aks_cluster_server" {
  type = string
}

variable "aks_cluster_ca_data" {
  type = string
}

variable "app_team_group_id" {
  type = string
}

variable "run_group_id" {
  type = string
}
