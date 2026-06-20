output "environment" {
  value = var.environment
}

output "resource_prefix" {
  value = module.root.resource_prefix
}

output "resource_group_name" {
  value = module.root.resource_group_name
}

output "location" {
  value = module.root.location
}

output "acr_login_server" {
  value = module.root.acr_login_server
}

output "acr_name" {
  value = module.root.acr_name
}

output "key_vault_name" {
  value = module.root.key_vault_name
}

output "aks_cluster_name" {
  value = module.root.aks_cluster_name
}

output "kubernetes_host" {
  value     = module.root.kubernetes_host
  sensitive = true
}

output "kubernetes_client_certificate" {
  value     = module.root.kubernetes_client_certificate
  sensitive = true
}

output "kubernetes_client_key" {
  value     = module.root.kubernetes_client_key
  sensitive = true
}

output "kubernetes_cluster_ca_certificate" {
  value     = module.root.kubernetes_cluster_ca_certificate
  sensitive = true
}

output "log_analytics_workspace_name" {
  value = module.root.log_analytics_workspace_name
}
