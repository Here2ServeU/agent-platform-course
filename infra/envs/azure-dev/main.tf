terraform {
  required_version = ">= 1.10.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.14"
    }
  }
  backend "azurerm" {}
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}

locals {
  tags = {
    owner       = var.owner
    environment = "dev"
    course      = "agent-platform"
    managed-by  = "terraform"
  }
}

module "aks" {
  source                          = "../../modules/aks"
  name                            = "platform-aks-dev"
  location                        = var.location
  admin_group_object_ids          = var.admin_group_object_ids
  api_server_authorized_ip_ranges = var.my_ip_cidrs
  tags                            = local.tags
}

output "kubeconfig_command" {
  value = module.aks.kubeconfig_command
}
