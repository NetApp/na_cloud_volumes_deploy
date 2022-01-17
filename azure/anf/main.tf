terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "2.81.0"
    }
  }
}

provider "azurerm" {
  features {}
  skip_provider_registration = "true"
}

resource "azurerm_resource_group" "example" {
  count = var.anf_create ? 1:0
  name     = "${var.prefix}-resources"
  location = var.location
}

resource "azurerm_virtual_network" "example" {
  count = var.vnet_creation_bool && var.anf_create ? 1:0
  #count = var.vnet_creation_bool ? 1:0
  name                = "${var.prefix}-virtualnetwork"
  location            = azurerm_resource_group.example[0].location
  resource_group_name = azurerm_resource_group.example[0].name
  address_space       = [var.az_vnet_address_space]
}

resource "azurerm_subnet" "example" {
  count = var.subnet_creation_bool && var.anf_create ? 1:0
  #count = var.subnet_creation_bool ? 1:0
  name                 = "${var.prefix}-subnet"
  resource_group_name  = azurerm_resource_group.example[0].name
  virtual_network_name = azurerm_virtual_network.example[0].name
  address_prefixes     = [var.az_subnet_address_prefix]

  delegation {
    name = "netapp"

    service_delegation {
      name    = "Microsoft.Netapp/volumes"
      actions = ["Microsoft.Network/networkinterfaces/*", "Microsoft.Network/virtualNetworks/subnets/join/action"]
    }
  }
}

resource "azurerm_netapp_account" "example" {
  count = var.anf_create ? 1:0
  name                = "${var.prefix}-netappaccount"
  location            = azurerm_resource_group.example[0].location
  resource_group_name = azurerm_resource_group.example[0].name
}

resource "azurerm_netapp_pool" "example" {
  count = var.anf_create ? 1:0
  name                = "${var.prefix}-netapppool"
  location            = azurerm_resource_group.example[0].location
  resource_group_name = azurerm_resource_group.example[0].name
  account_name        = azurerm_netapp_account.example[0].name
  service_level       = var.az_netapp_pool_service_level
  size_in_tb          = var.az_capacity_pool_size
}

locals {
  subnet_id_value = var.subnet_creation_bool ? azurerm_subnet.example[0].id : var.subnet_id_for_anf_vol
}

resource "azurerm_netapp_volume" "example" {
  count = var.anf_create ? 1:0
  lifecycle {
    prevent_destroy = true
  }

  name                       = "${var.prefix}-netappvolume"
  location                   = azurerm_resource_group.example[0].location
  resource_group_name        = azurerm_resource_group.example[0].name
  account_name               = azurerm_netapp_account.example[0].name
  pool_name                  = azurerm_netapp_pool.example[0].name
  volume_path                = var.az_volume_path
  service_level              = var.az_netapp_vol_service_level
  subnet_id                  = local.subnet_id_value
  protocols                  = [var.az_netapp_vol_protocol]
  security_style             = var.az_netapp_vol_security_style
  storage_quota_in_gb        = var.az_netapp_vol_storage_quota
  
    export_policy_rule {
    rule_index        = 1
    allowed_clients   = ["0.0.0.0/0"]
    protocols_enabled = [var.az_netapp_vol_protocol]
    unix_read_only    = false
    unix_read_write   = true
  }
}
