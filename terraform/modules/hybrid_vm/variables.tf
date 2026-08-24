variable "resource_group_name" {
  description = "Resource group where the migration target VMs are deployed."
  type        = string
}

variable "location" {
  description = "Azure region for the migration target VMs."
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for the migrated VM network interfaces."
  type        = string
}

variable "admin_username" {
  description = "Administrator username for all migrated VMs."
  type        = string
}

variable "admin_password" {
  description = "Administrator password for Windows VMs."
  type        = string
  sensitive   = true
  default     = null
}

variable "ssh_public_key" {
  description = "SSH public key for Linux VMs."
  type        = string
  default     = null
}

variable "recovery_vault_name" {
  description = "Name of the Recovery Services Vault used to protect the migrated VMs."
  type        = string
}

variable "backup_policy_id" {
  description = "Resource ID of the backup policy applied to migrated VMs."
  type        = string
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
}

variable "tags" {
  description = "Tags applied to all resources in this module."
  type        = map(string)
  default     = {}
}
