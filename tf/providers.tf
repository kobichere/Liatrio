terraform {
  required_version = ">= 1.10" #1.14.3
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.57"
    }
  }

  backend "azurerm" {}
}

provider "azurerm" {
  features {}

  # use_azure_cli = true

}
