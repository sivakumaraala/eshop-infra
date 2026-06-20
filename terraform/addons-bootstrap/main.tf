resource "kubectl_manifest" "argocd_project" {
  yaml_body = yamlencode({
    apiVersion = "argoproj.io/v1alpha1"
    kind       = "AppProject"
    metadata = {
      name      = local.argocd_project_name
      namespace = var.argocd_namespace
    }
    spec = {
      description = "Bootstrap project for the test microservice platform."
      sourceRepos = [var.gitops_repo_url]
      destinations = [
        {
          namespace = var.argocd_namespace
          server    = "https://kubernetes.default.svc"
        },
        {
          namespace = local.dev_namespace
          server    = "https://kubernetes.default.svc"
        },
        {
          namespace = local.prod_namespace
          server    = "https://kubernetes.default.svc"
        }
      ]
      clusterResourceWhitelist = [
        {
          group = ""
          kind  = "Namespace"
        }
      ]
      namespaceResourceWhitelist = [
        {
          group = ""
          kind  = "ConfigMap"
        },
        {
          group = ""
          kind  = "LimitRange"
        },
        {
          group = ""
          kind  = "ResourceQuota"
        },
        {
          group = ""
          kind  = "Secret"
        },
        {
          group = ""
          kind  = "Service"
        },
        {
          group = ""
          kind  = "ServiceAccount"
        },
        {
          group = ""
          kind  = "PersistentVolumeClaim"
        },
        {
          group = "apps"
          kind  = "Deployment"
        },
        {
          group = "apps"
          kind  = "StatefulSet"
        },
        {
          group = "autoscaling"
          kind  = "HorizontalPodAutoscaler"
        },
        {
          group = "batch"
          kind  = "Job"
        },
        {
          group = "networking.k8s.io"
          kind  = "Ingress"
        },
        {
          group = "rbac.authorization.k8s.io"
          kind  = "Role"
        },
        {
          group = "rbac.authorization.k8s.io"
          kind  = "RoleBinding"
        },
        {
          group = "argoproj.io"
          kind  = "Application"
        }
      ]
    }
  })
}

resource "kubectl_manifest" "argocd_bootstrap_application" {
  yaml_body = yamlencode({
    apiVersion = "argoproj.io/v1alpha1"
    kind       = "Application"
    metadata = {
      name      = local.argocd_bootstrap_application_name
      namespace = var.argocd_namespace
    }
    spec = {
      project = local.argocd_project_name
      source = {
        repoURL        = var.gitops_repo_url
        targetRevision = var.gitops_target_revision
        path           = var.gitops_bootstrap_path
      }
      destination = {
        server    = "https://kubernetes.default.svc"
        namespace = var.argocd_namespace
      }
      syncPolicy = {
        automated = {
          prune    = true
          selfHeal = true
        }
        syncOptions = [
          "CreateNamespace=true",
          "ApplyOutOfSyncOnly=true"
        ]
      }
    }
  })

  depends_on = [
    kubectl_manifest.argocd_project
  ]
}

resource "kubectl_manifest" "argocd_gitops_repo_secret" {
  yaml_body = yamlencode({
    apiVersion = "v1"
    kind       = "Secret"
    metadata = {
      name      = "gitops-repo-creds"
      namespace = var.argocd_namespace
      labels = {
        "argocd.argoproj.io/secret-type" = "repository"
      }
    }
    type = "Opaque"
    stringData = {
      url      = var.gitops_repo_url
      username = var.argocd_repo_username
      password = var.argocd_repo_pat
    }
  })
}
