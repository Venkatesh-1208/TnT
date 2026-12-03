variable "app_env_slug" {
  type = string
}

variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "vnet_address_space" {
  type = list(string)
}

variable "subnet_prefixes" {
  type = object({
    aks                  = string
    agc                  = string
    private_endpoints    = string
    postgresql_delegated = string
  })
}

variable "enable_postgresql" {
  type = bool
}

variable "enable_azure_sql" {
  type = bool
}

variable "tags" {
  type = map(string)
}
