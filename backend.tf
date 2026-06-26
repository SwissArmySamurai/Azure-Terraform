terraform {
  backend "azurerm" {
    resource_group_name  = "rg-storage"
    storage_account_name = "tfstatezpp11zvd"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
  }
}
