#Provider and version configuration for AzureRM
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.50.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.7.2"
    }
  }
}

#AzureRM Provider Configuration
provider "azurerm" {
  features {}
  subscription_id = "a265813d-6d5d-4cdf-8159-d385b5109d8e"
}