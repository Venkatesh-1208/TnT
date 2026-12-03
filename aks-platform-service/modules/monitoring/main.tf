# =============================================================================
# Managed Grafana Access Control (Application Team + RUN Operations)
# =============================================================================

resource "azurerm_role_assignment" "grafana_app_viewer" {
  scope                = var.central_managed_grafana_id
  role_definition_name = "Grafana Viewer"
  principal_id         = var.app_team_group_id
}

resource "azurerm_role_assignment" "grafana_run_editor" {
  scope                = var.central_managed_grafana_id
  role_definition_name = "Grafana Editor"
  principal_id         = var.run_operators_group_id
}

# =============================================================================
# Actionable Azure Monitor Alerts (AKS, AGC/WAF, Database, Backup)
# =============================================================================

resource "azurerm_monitor_metric_alert" "aks_node_cpu" {
  name                = "alert-aks-cpu-${var.app_env_slug}"
  resource_group_name = var.resource_group_name
  scopes              = [var.aks_cluster_id]
  description         = "Alerts when AKS node CPU utilization exceeds 85%."
  severity            = 2
  frequency           = "PT5M"
  window_size         = "PT15M"
  tags                = var.tags

  criteria {
    metric_namespace = "Microsoft.ContainerService/managedClusters"
    metric_name      = "node_cpu_usage_percentage"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 85
  }

  action {
    action_group_id = var.action_group_id
  }
}

resource "azurerm_monitor_metric_alert" "aks_node_memory" {
  name                = "alert-aks-mem-${var.app_env_slug}"
  resource_group_name = var.resource_group_name
  scopes              = [var.aks_cluster_id]
  description         = "Alerts when AKS node working set memory utilization exceeds 85%."
  severity            = 2
  frequency           = "PT5M"
  window_size         = "PT15M"
  tags                = var.tags

  criteria {
    metric_namespace = "Microsoft.ContainerService/managedClusters"
    metric_name      = "node_memory_working_set_percentage"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 85
  }

  action {
    action_group_id = var.action_group_id
  }
}

resource "azurerm_monitor_scheduled_query_rules_alert_v2" "waf_blocked_spike" {
  name                  = "alert-waf-blocks-${var.app_env_slug}"
  resource_group_name   = var.resource_group_name
  location              = var.location
  display_name          = "WAF Blocked Requests Spike (${var.app_env_slug})"
  description           = "Alerts when Application Gateway for Containers WAF blocks more than 50 requests in 5 minutes."
  severity              = 2
  enabled               = true
  evaluation_frequency  = "PT5M"
  window_duration       = "PT5M"
  scopes                = [var.central_log_analytics_workspace_id]
  skip_query_validation = true
  tags                  = var.tags

  criteria {
    query                   = <<-QUERY
      AGCRequestLog
      | where _ResourceId =~ "${var.alb_id}"
      | where Action == "Block"
      | summarize BlockedCount = count() by bin(TimeGenerated, 5m)
    QUERY
    time_aggregation_method = "Count"
    operator                = "GreaterThan"
    threshold               = 50

    failing_periods {
      minimum_failing_periods_to_trigger_alert = 1
      number_of_evaluation_periods             = 1
    }
  }

  action {
    action_groups = [var.action_group_id]
  }
}

resource "azurerm_monitor_metric_alert" "postgresql_cpu" {
  count               = var.database_type == "PostgreSQL PaaS" && var.postgresql_server_id != null ? 1 : 0
  name                = "alert-psql-cpu-${var.app_env_slug}"
  resource_group_name = var.resource_group_name
  scopes              = [var.postgresql_server_id]
  description         = "Alerts when PostgreSQL PaaS CPU exceeds 85%."
  severity            = 2
  frequency           = "PT5M"
  window_size         = "PT15M"
  tags                = var.tags

  criteria {
    metric_namespace = "Microsoft.DBforPostgreSQL/flexibleServers"
    metric_name      = "cpu_percent"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 85
  }

  action {
    action_group_id = var.action_group_id
  }
}

resource "azurerm_monitor_metric_alert" "mssql_dtu_cpu" {
  count               = var.database_type == "Azure SQL" && var.mssql_database_id != null ? 1 : 0
  name                = "alert-sqldb-cpu-${var.app_env_slug}"
  resource_group_name = var.resource_group_name
  scopes              = [var.mssql_database_id]
  description         = "Alerts when Azure SQL CPU percentage exceeds 85%."
  severity            = 2
  frequency           = "PT5M"
  window_size         = "PT15M"
  tags                = var.tags

  criteria {
    metric_namespace = "Microsoft.Sql/servers/databases"
    metric_name      = "cpu_percent"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 85
  }

  action {
    action_group_id = var.action_group_id
  }
}

locals {
  rendered_dashboard_json = templatefile("${path.module}/dashboards/app-platform-dashboard.json", {
    application   = var.application
    environment   = var.environment
    app_env_slug  = var.app_env_slug
    database_type = var.database_type
    aks_id        = var.aks_cluster_id
    alb_id        = var.alb_id
  })
}
