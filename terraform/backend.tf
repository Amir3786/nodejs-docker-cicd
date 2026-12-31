terraform {
  backend "azurerm" {
    resource_group_name  = "rg-nodejs-tfstate"
    storage_account_name = "stnodejstfrzfql9"
    container_name       = "tfstate"
    key                  = "nodejs-cicd.tfstate"

    use_msi          = true
    use_azuread_auth = true
  }
}
