# Storage Account for Terraform State
resource "random_string" "storage_account_suffix" {
  length  = 8
  upper   = false
  special = false
}

resource "azurerm_storage_account" "st_tfstate" {
  name                     = "tfstate${random_string.storage_account_suffix.result}"
  resource_group_name      = azurerm_resource_group.rg_storage.name
  location                 = azurerm_resource_group.rg_storage.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = "Development"
  }
}

resource "azurerm_storage_container" "tfstate_container" {
  name                  = "tfstate"
  storage_account_id    = azurerm_storage_account.st_tfstate.id
  container_access_type = "private"
}

#Second Storage Account for general use
resource "azurerm_storage_account" "st_general" {
  name                     = "stgeneral${random_string.storage_account_suffix.result}"
  resource_group_name      = azurerm_resource_group.rg_storage.name
  location                 = azurerm_resource_group.rg_storage.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = "Development"
  }
}

resource "azurerm_storage_container" "st_container" {
  name                  = "blob-container"
  storage_account_id    = azurerm_storage_account.st_general.id
  container_access_type = "private"
}