data "terraform_remote_state" "foundation" {
  backend = "azurerm"

  config = {
    resource_group_name  = var.state_resource_group_name
    storage_account_name = var.state_storage_account_name
    container_name       = var.state_container_name
    key                  = local.foundation_state_key
  }
}

provider "kubernetes" {
  host                   = data.terraform_remote_state.foundation.outputs.kubernetes_host
  client_certificate     = base64decode(data.terraform_remote_state.foundation.outputs.kubernetes_client_certificate)
  client_key             = base64decode(data.terraform_remote_state.foundation.outputs.kubernetes_client_key)
  cluster_ca_certificate = base64decode(data.terraform_remote_state.foundation.outputs.kubernetes_cluster_ca_certificate)
}

provider "helm" {
  kubernetes {
    host                   = data.terraform_remote_state.foundation.outputs.kubernetes_host
    client_certificate     = base64decode(data.terraform_remote_state.foundation.outputs.kubernetes_client_certificate)
    client_key             = base64decode(data.terraform_remote_state.foundation.outputs.kubernetes_client_key)
    cluster_ca_certificate = base64decode(data.terraform_remote_state.foundation.outputs.kubernetes_cluster_ca_certificate)
  }
}
