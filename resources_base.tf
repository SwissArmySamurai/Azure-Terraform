###Resource Groups for various components###

# RG for a Storage Account
resource "azurerm_resource_group" "rg_storage" {
  name     = "rg-storage"
  location = var.location
}

# RG for Azure Virtual Desktop
resource "azurerm_resource_group" "rg_avd" {
  name     = "rg-avd"
  location = var.location
}

# RG for Azure Key Vault
resource "azurerm_resource_group" "rg_akv" {
  name     = "rg-akv"
  location = var.location
}

# RG for ClickOps
resource "azurerm_resource_group" "rg_clickops" {
  name     = "rg-clickops"
  location = var.location
}

# RG for AKS Cluster
resource "azurerm_resource_group" "rg_aks" {
  name     = "rg-aks"
  location = var.location
}