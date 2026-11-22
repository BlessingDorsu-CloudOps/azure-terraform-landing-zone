# 1. Tell Terraform which cloud plugin (Provider) to download
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.0"
    }
  }
}

# 2. Configure the Azure provider (uses your 'az login' session automatically)
provider "azurerm" {
  features {}
  subscription_id = "6de26b25-d74a-4b84-85c1-1c5caf4878f5" # <-- Replace this with your ID from 'az account show'
}

# 3. Create the Resource Group (the container for your resources)
resource "azurerm_resource_group" "hub_rg" {
  name     = "rg-${var.project_name}-hub"
  location = var.location
}

# 4. Create the Hub Virtual Network (VNET)
resource "azurerm_virtual_network" "hub_vnet" {
  name                = "vnet-${var.project_name}-hub"
  location            = azurerm_resource_group.hub_rg.location
  resource_group_name = azurerm_resource_group.hub_rg.name
  address_space       = ["10.0.0.0/16"]
}

# 5. Create a Subnet inside that VNET
resource "azurerm_subnet" "workload_subnet" {
  name                 = "snet-workloads"
  resource_group_name  = azurerm_resource_group.hub_rg.name
  virtual_network_name = azurerm_virtual_network.hub_vnet.name
  address_prefixes     = ["10.0.1.0/24"]
}