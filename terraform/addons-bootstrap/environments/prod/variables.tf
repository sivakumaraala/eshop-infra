variable "argocd_repo_pat" {
  type        = string
  description = "PAT forwarded to the bootstrap module so Argo CD can read the GitOps repo."
  sensitive   = true
}
