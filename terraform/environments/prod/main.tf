terraform {
  required_version = ">= 1.8.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }
}

provider "azurerm" {
  features {
    recovery_services_vault {
      recover_soft_deleted_backup_protected_vm = true
    }
  }
}

resource "azurerm_resource_group" "hybrid_migration" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

resource "azurerm_virtual_network" "hub" {
  name                = "vnet-hub-hybrid-migration"
  location            = azurerm_resource_group.hybrid_migration.location
  resource_group_name = azurerm_resource_group.hybrid_migration.name
  address_space       = [var.vnet_address_space]
  tags                = var.tags
}

resource "azurerm_subnet" "gateway_subnet" {
  name                 = "GatewaySubnet"
  resource_group_name  = azurerm_resource_group.hybrid_migration.name
  virtual_network_name = azurerm_virtual_network.hub.name
  address_prefixes     = [var.gateway_subnet_prefix]
}

resource "azurerm_subnet" "workload_subnet" {
  name                 = "snet-workloads"
  resource_group_name  = azurerm_resource_group.hybrid_migration.name
  virtual_network_name = azurerm_virtual_network.hub.name
  address_prefixes     = [var.workload_subnet_prefix]
}

module "vpn_gateway" {
  source = "../../modules/vpn_gateway"

  gateway_name          = "vgw-hybrid-migration-01"
  resource_group_name   = azurerm_resource_group.hybrid_migration.name
  location              = azurerm_resource_group.hybrid_migration.location
  gateway_subnet_id     = azurerm_subnet.gateway_subnet.id
  onprem_gateway_ip     = var.onprem_gateway_ip
  onprem_address_space  = var.onprem_address_space
  shared_key            = var.vpn_shared_key
  tags                  = var.tags
}

module "recovery_vault" {
  source = "../../modules/recovery_vault"

  vault_name          = "rsv-hybrid-migration-01"
  resource_group_name = azurerm_resource_group.hybrid_migration.name
  location            = azurerm_resource_group.hybrid_migration.location
  tags                = var.tags
}

module "hybrid_vm" {
  source = "../../modules/hybrid_vm"

  resource_group_name = azurerm_resource_group.hybrid_migration.name
  location            = azurerm_resource_group.hybrid_migration.location
  subnet_id           = azurerm_subnet.workload_subnet.id
  admin_username      = var.vm_admin_username
  admin_password      = var.vm_admin_password
  ssh_public_key      = var.vm_ssh_public_key
  recovery_vault_name = module.recovery_vault.vault_name
  backup_policy_id    = module.recovery_vault.backup_policy_id
  vms                 = var.vms
  tags                = var.tags
}
