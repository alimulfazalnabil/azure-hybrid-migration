terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate"
    storage_account_name = "sttfstatehybridmig"
    container_name       = "tfstate"
    key                  = "prod/hybrid-migration.tfstate"
  }
}
