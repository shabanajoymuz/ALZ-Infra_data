terraform {
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
  backend "azurerm" {}
}

provider "azurerm" {
  alias = "mgmt"
  features {}
  subscription_id = var.inputs.mgmt_subscription_id
}

provider "azurerm" {
  alias = "conn"
  features {}
  subscription_id = var.inputs.conn_subscription_id
}

provider "azurerm" {
  alias = "foundation"
  features {}
  subscription_id = var.inputs.foundation_subscription_id
}

provider "azurerm" {
  alias = "data-prod"
  features {}
  subscription_id = var.inputs.data_prod_subscription_id
  resource_providers_to_register = [
    "Microsoft.Fabric"
  ]
}

provider "azurerm" {
  alias = "data-preprd"
  features {}
  subscription_id = var.inputs.data_preprd_subscription_id
  resource_providers_to_register = [
    "Microsoft.Fabric"
  ]
}
provider "azurerm" {
  features {}
}
