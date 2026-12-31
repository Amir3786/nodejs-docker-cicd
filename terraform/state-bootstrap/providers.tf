provider "azurerm" {
  features {}

  use_msi             = true
  subscription_id     = "d38ea139-3063-4b27-9261-49cfd33285cb"
  storage_use_azuread = true
}
