resource "azurerm_resource_group" "state" {
  name     = var.state_resource_group_name
  location = var.location
  tags     = local.common_tags
}

resource "azurerm_storage_account" "state" {
  name                            = var.state_storage_account_name
  resource_group_name             = azurerm_resource_group.state.name
  location                        = azurerm_resource_group.state.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  allow_nested_items_to_be_public = false
  min_tls_version                 = "TLS1_2"
  # Bootstrap state storage needs shared key access so Terraform can create
  # the blob container for the remote backend.
  shared_access_key_enabled         = true
  infrastructure_encryption_enabled = false
  tags                              = local.common_tags
}

resource "azurerm_storage_container" "state" {
  name                  = var.state_container_name
  storage_account_name  = azurerm_storage_account.state.name
  container_access_type = "private"
}
