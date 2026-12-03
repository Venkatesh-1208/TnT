output "grafana_reference" {
  value = {
    endpoint       = var.central_managed_grafana_endpoint
    dashboard_uid  = "platform-${var.app_env_slug}"
    dashboard_json = local.rendered_dashboard_json
  }
}
