provider "azurerm" {
  features {}

  use_msi             = true
  storage_use_azuread = true
}
