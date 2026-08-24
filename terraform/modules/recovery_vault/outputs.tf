output "vault_id" {
  description = "Resource ID of the Recovery Services Vault."
  value       = azurerm_recovery_services_vault.vault.id
}

output "vault_name" {
  description = "Name of the Recovery Services Vault."
  value       = azurerm_recovery_services_vault.vault.name
}

output "backup_policy_id" {
  description = "Resource ID of the VM backup policy."
  value       = azurerm_backup_policy_vm.vm_backup_policy.id
}
