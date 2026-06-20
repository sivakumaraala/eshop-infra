module "root" {
  source           = "../../"
  environment      = "dev"
  argocd_repo_pat  = var.argocd_repo_pat
}
