output "virtual_network_id" {
  description = "ID of the Azure Virtual Network"
  value       = azurerm_virtual_network.main.id
}

output "subnet_id" {
  description = "ID of the Azure Subnet"
  value       = azurerm_subnet.main.id
}

output "network_security_group_id" {
  description = "ID of the Network Security Group"
  value       = azurerm_network_security_group.main.id
}

output "public_ip_address" {
  description = "Public IP address of the application VM"
  value       = azurerm_public_ip.main.ip_address
}

output "network_interface_id" {
  description = "ID of the Network Interface"
  value       = azurerm_network_interface.main.id
}
