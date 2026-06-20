module "root" {
  source           = "../../"
  environment      = "prod"
  argocd_repo_pat  = var.argocd_repo_pat
}
