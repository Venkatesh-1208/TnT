output "onboarding_manifests" {
  description = "Central Argo CD onboarding descriptors (cluster secret, AppProject, Application) for GitOps PR registration."
  sensitive   = true
  value = {
    central_argocd_url          = var.argocd_url
    cluster_registration_secret = local.cluster_registration_secret
    app_project_manifest        = local.app_project_manifest
    application_manifest        = local.application_manifest
  }
}
