output "linux_vm_ids" {
  description = "Resource IDs of the migrated Linux VMs."
  value       = { for k, v in azurerm_linux_virtual_machine.linux_vm : k => v.id }
}

output "windows_vm_ids" {
  description = "Resource IDs of the migrated Windows VMs."
  value       = { for k, v in azurerm_windows_virtual_machine.windows_vm : k => v.id }
}

output "network_interface_ids" {
  description = "Resource IDs of the network interfaces attached to migrated VMs."
  value       = { for k, v in azurerm_network_interface.vm_nic : k => v.id }
}
