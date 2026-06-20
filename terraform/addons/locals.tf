locals {
  resource_prefix                   = "${var.project_name}-${var.environment}"
  foundation_state_key              = "${var.environment}.tfstate"
  argocd_project_name               = "${var.project_name}-platform"
  argocd_bootstrap_application_name = "${var.project_name}-bootstrap"
  dev_namespace                     = "dev"
  prod_namespace                    = "prod"
}
