output "gateway_id" {
  description = "Resource ID of the Azure Virtual Network Gateway."
  value       = azurerm_virtual_network_gateway.vpn_gateway.id
}

output "gateway_public_ip" {
  description = "Public IP address assigned to the Virtual Network Gateway."
  value       = azurerm_public_ip.vpn_pip.ip_address
}

output "local_network_gateway_id" {
  description = "Resource ID of the Local Network Gateway representing the on-premises site."
  value       = azurerm_local_network_gateway.onprem_gateway.id
}

output "connection_id" {
  description = "Resource ID of the site-to-site VPN connection."
  value       = azurerm_virtual_network_gateway_connection.onprem_connection.id
}
