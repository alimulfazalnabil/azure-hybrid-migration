variable "vault_name" {
  description = "Name of the Recovery Services Vault."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group where the vault is deployed."
  type        = string
}

variable "location" {
  description = "Azure region for the vault."
  type        = string
}

variable "backup_policy_name" {
  description = "Name of the VM backup policy attached to the vault."
  type        = string
  default     = "policy-vm-daily"
}

variable "backup_timezone" {
  description = "Timezone used for scheduling backup jobs."
  type        = string
  default     = "UTC"
}

variable "backup_time" {
  description = "Time of day (HH:mm) the daily backup job runs, in the configured timezone."
  type        = string
  default     = "23:00"
}

variable "retention_daily_count" {
  description = "Number of daily recovery points to retain."
  type        = number
  default     = 30
}

variable "tags" {
  description = "Tags applied to all resources in this module."
  type        = map(string)
  default     = {}
}
