locals {
  project_name     = "${var.application}-${var.environment}"
  application_name = "${var.application}-${var.environment}"

  # Cluster registration secret (Azure Entra ID / Workload Identity exec-based auth; zero embedded Git credentials)
  cluster_registration_secret = yamlencode({
    apiVersion = "v1"
    kind       = "Secret"
    metadata = {
      name      = "cluster-${var.aks_cluster_name}"
      namespace = var.argocd_namespace
      labels = {
        "argocd.argoproj.io/secret-type" = "cluster"
        "platform.internal/application"  = var.application
        "platform.internal/environment"  = var.environment
        "platform.internal/persistence"  = "stateless"
      }
    }
    type = "Opaque"
    stringData = {
      name   = var.aks_cluster_name
      server = var.aks_cluster_server
      config = jsonencode({
        execProviderConfig = {
          command    = "argocd-k8s-auth"
          args       = ["azure"]
          apiVersion = "client.authentication.k8s.io/v1beta1"
        }
        tlsClientConfig = {
          insecure = false
          caData   = var.aks_cluster_ca_data
        }
      })
    }
  })

  # Least-privilege AppProject scoped strictly to this app, env, Git repo, and namespace
  app_project_manifest = yamlencode({
    apiVersion = "argoproj.io/v1alpha1"
    kind       = "AppProject"
    metadata = {
      name      = local.project_name
      namespace = var.argocd_namespace
      labels = {
        "platform.internal/application" = var.application
        "platform.internal/environment" = var.environment
      }
    }
    spec = {
      description = "Least-privilege Argo CD project for ${var.application} (${var.environment})"
      sourceRepos = [var.git_repository]
      destinations = [
        {
          namespace = var.app_namespace
          server    = var.aks_cluster_server
        }
      ]
      clusterResourceWhitelist = []
      namespaceResourceBlacklist = [
        {
          group = ""
          kind  = "PersistentVolumeClaim"
        }
      ]
      roles = [
        {
          name        = "app-team-deployer"
          description = "Application team sync and read-only troubleshooting role"
          policies = [
            "p, proj:${local.project_name}:app-team-deployer, applications, get, ${local.project_name}/*, allow",
            "p, proj:${local.project_name}:app-team-deployer, applications, sync, ${local.project_name}/*, allow"
          ]
          groups = [var.app_team_group_id]
        },
        {
          name        = "run-operator"
          description = "RUN operations resync and recovery role"
          policies = [
            "p, proj:${local.project_name}:run-operator, applications, *, ${local.project_name}/*, allow"
          ]
          groups = [var.run_group_id]
        }
      ]
    }
  })

  # Authoritative GitOps Application with automated sync & self-heal for stateless recovery
  application_manifest = yamlencode({
    apiVersion = "argoproj.io/v1alpha1"
    kind       = "Application"
    metadata = {
      name      = local.application_name
      namespace = var.argocd_namespace
      finalizers = [
        "resources-finalizer.argocd.argoproj.io"
      ]
    }
    spec = {
      project = local.project_name
      source = {
        repoURL        = var.git_repository
        targetRevision = var.gitops_target_revision
        path           = var.gitops_path
      }
      destination = {
        server    = var.aks_cluster_server
        namespace = var.app_namespace
      }
      syncPolicy = {
        automated = {
          prune    = true
          selfHeal = true
        }
        syncOptions = [
          "CreateNamespace=false",
          "ApplyOutOfSyncOnly=true",
          "ServerSideApply=true"
        ]
        retry = {
          limit = 5
          backoff = {
            duration    = "10s"
            factor      = 2
            maxDuration = "5m"
          }
        }
      }
    }
  })
}

# Validate that the requested Git repository matches an authorized enterprise Git prefix
check "authorized_git_repository" {
  assert {
    condition     = anytrue([for prefix in var.authorized_prefixes : startswith(var.git_repository, prefix)])
    error_message = "git_repository (${var.git_repository}) must match one of the authorized prefixes: ${join(", ", var.authorized_prefixes)}."
  }
}
