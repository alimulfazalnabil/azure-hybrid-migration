variable "gateway_name" {
  description = "Name of the Azure Virtual Network Gateway."
  type        = string
}

variable "local_gateway_name" {
  description = "Name of the Local Network Gateway representing the on-premises endpoint."
  type        = string
  default     = "lgw-onprem-01"
}

variable "connection_name" {
  description = "Name of the site-to-site VPN connection."
  type        = string
  default     = "cn-onprem-to-azure"
}

variable "resource_group_name" {
  description = "Resource group where the gateway resources are deployed."
  type        = string
}

variable "location" {
  description = "Azure region for the gateway resources."
  type        = string
}

variable "gateway_subnet_id" {
  description = "Subnet ID of the dedicated GatewaySubnet."
  type        = string
}

variable "onprem_gateway_ip" {
  description = "Public IP address of the on-premises VPN device."
  type        = string
}

variable "onprem_address_space" {
  description = "CIDR ranges of the on-premises network reachable through the tunnel."
  type        = list(string)
}

variable "shared_key" {
  description = "Pre-shared key for the IPsec site-to-site connection."
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Tags applied to all resources in this module."
  type        = map(string)
  default     = {}
}
