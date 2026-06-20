variable "project_name" {
  type        = string
  description = "Project name prefix."
  default     = "test-microservice"
}

variable "environment" {
  type        = string
  description = "Target environment name."
}

variable "gitops_repo_url" {
  type        = string
  description = "GitOps repository URL that Argo CD should watch."
  default     = "https://tnzrhub.ghe.com/TNZR-McGaw/test-microservice-gitops.git"
}

variable "argocd_repo_username" {
  type        = string
  description = "Username Argo CD should use when authenticating to the GitOps repo."
  default     = "x-access-token"
}

variable "argocd_repo_pat" {
  type        = string
  description = "Personal access token for Argo CD to access the private GitOps repo."
  default     = ""
  sensitive   = true
}

variable "gitops_target_revision" {
  type        = string
  description = "Git revision Argo CD should track."
  default     = "main"
}

variable "gitops_bootstrap_path" {
  type        = string
  description = "Bootstrap folder inside the GitOps repository."
  default     = "bootstrap"
}

variable "argocd_namespace" {
  type        = string
  description = "Namespace where Argo CD is installed."
  default     = "argocd"
}

variable "state_resource_group_name" {
  type        = string
  description = "Resource group for Terraform state."
  default     = "test-microservice-tfstate-rg"
}

variable "state_storage_account_name" {
  type        = string
  description = "Storage account for Terraform state."
  default     = "testmicroservicetfstate"
}

variable "state_container_name" {
  type        = string
  description = "Blob container for Terraform state."
  default     = "tfstate"
}
