variable "resource_group_name" {
  description = "Name of the resource group for the hybrid migration landing zone."
  type        = string
  default     = "rg-hybrid-migration-prod"
}

variable "location" {
  description = "Azure region for all resources."
  type        = string
  default     = "eastus2"
}

variable "vnet_address_space" {
  description = "CIDR block for the hub virtual network."
  type        = string
  default     = "10.20.0.0/16"
}

variable "gateway_subnet_prefix" {
  description = "CIDR block for the GatewaySubnet."
  type        = string
  default     = "10.20.0.0/27"
}

variable "workload_subnet_prefix" {
  description = "CIDR block for the migrated workload subnet."
  type        = string
  default     = "10.20.1.0/24"
}

variable "onprem_gateway_ip" {
  description = "Public IP address of the on-premises VPN device."
  type        = string
}

variable "onprem_address_space" {
  description = "CIDR ranges of the on-premises network reachable through the tunnel."
  type        = list(string)
}

variable "vpn_shared_key" {
  description = "Pre-shared key for the IPsec site-to-site connection."
  type        = string
  sensitive   = true
}

variable "vm_admin_username" {
  description = "Administrator username for migrated VMs."
  type        = string
  default     = "azureadmin"
}

variable "vm_admin_password" {
  description = "Administrator password for migrated Windows VMs."
  type        = string
  sensitive   = true
  default     = null
}

variable "vm_ssh_public_key" {
  description = "SSH public key for migrated Linux VMs."
  type        = string
  default     = null
}

variable "vms" {
  description = "Map of migration target VMs keyed by VM name."
  type = map(object({
    os_type         = string
    vm_size         = string
    image_publisher = string
    image_offer     = string
    image_sku       = string
  }))
  default = {}
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default = {
    project     = "azure-hybrid-migration"
    environment = "prod"
    managed_by  = "terraform"
  }
}
