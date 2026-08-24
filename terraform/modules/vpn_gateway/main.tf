resource "azurerm_public_ip" "vpn_pip" {
  name                = "pip-vpn-gateway-01"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}

resource "azurerm_virtual_network_gateway" "vpn_gateway" {
  name                = var.gateway_name
  location            = var.location
  resource_group_name = var.resource_group_name
  type                = "Vpn"
  vpn_type            = "RouteBased"
  sku                 = "VpnGw1AZ"
  active_active       = false
  enable_bgp          = false
  generation          = "Generation1"

  ip_configuration {
    name                          = "vnetGatewayConfig"
    public_ip_address_id         = azurerm_public_ip.vpn_pip.id
    private_ip_address_allocation = "Dynamic"
    subnet_id                     = var.gateway_subnet_id
  }

  tags = var.tags
}

resource "azurerm_local_network_gateway" "onprem_gateway" {
  name                = var.local_gateway_name
  location            = var.location
  resource_group_name = var.resource_group_name
  gateway_address     = var.onprem_gateway_ip
  address_space       = var.onprem_address_space
  tags                = var.tags
}

resource "azurerm_virtual_network_gateway_connection" "onprem_connection" {
  name                       = var.connection_name
  location                   = var.location
  resource_group_name        = var.resource_group_name
  type                        = "IPsec"
  virtual_network_gateway_id  = azurerm_virtual_network_gateway.vpn_gateway.id
  local_network_gateway_id    = azurerm_local_network_gateway.onprem_gateway.id
  shared_key                  = var.shared_key
  tags                        = var.tags
}
