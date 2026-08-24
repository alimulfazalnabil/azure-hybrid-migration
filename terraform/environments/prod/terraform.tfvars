resource_group_name     = "rg-hybrid-migration-prod"
location                = "eastus2"
vnet_address_space      = "10.20.0.0/16"
gateway_subnet_prefix   = "10.20.0.0/27"
workload_subnet_prefix  = "10.20.1.0/24"

onprem_gateway_ip    = "203.0.113.10"
onprem_address_space = ["192.168.0.0/16"]
vpn_shared_key       = "REPLACE_WITH_SECURE_SHARED_KEY"

vm_admin_username = "azureadmin"
vm_ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAA...REPLACE_WITH_PUBLIC_KEY"
# vm_admin_password must NOT be committed here; supply it via TF_VAR_vm_admin_password
# or a pipeline secret at apply time.

vms = {
  "vm-linux-migrated-01" = {
    os_type         = "Linux"
    vm_size         = "Standard_D2s_v5"
    image_publisher = "Canonical"
    image_offer     = "0001-com-ubuntu-server-jammy"
    image_sku       = "22_04-lts-gen2"
  }
  "vm-win-migrated-01" = {
    os_type         = "Windows"
    vm_size         = "Standard_D2s_v5"
    image_publisher = "MicrosoftWindowsServer"
    image_offer     = "WindowsServer"
    image_sku       = "2022-datacenter-azure-edition"
  }
}

tags = {
  project     = "azure-hybrid-migration"
  environment = "prod"
  managed_by  = "terraform"
}
