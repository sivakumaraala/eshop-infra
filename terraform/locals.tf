locals {
  resource_prefix     = "${var.project_name}-${var.environment}"
  resource_group_name = coalesce(var.resource_group_name, "${local.resource_prefix}-rg")
  vnet_name           = "${local.resource_prefix}-vnet"
  aks_subnet_name     = "${local.resource_prefix}-aks-subnet"
  acr_name            = substr(lower(replace("${var.project_name}${var.environment}${random_string.suffix.result}acr", "-", "")), 0, 50)
  key_vault_name      = substr(lower(replace("${var.project_name}-${var.environment}-${random_string.suffix.result}-kv", "_", "-")), 0, 24)
  aks_name            = substr(lower(replace("${var.project_name}-${var.environment}-${random_string.suffix.result}-aks", "_", "-")), 0, 63)
  log_analytics_name  = substr(lower(replace("${var.project_name}-${var.environment}-${random_string.suffix.result}-law", "_", "-")), 0, 63)
  common_tags = merge(
    {
      project     = var.project_name
      environment = var.environment
      managed-by  = "terraform"
    },
    var.tags
  )
}
