output "resource_group_name" {
  description = "Name of the Azure Resource Group"
  value       = azurerm_resource_group.main.name
}

output "virtual_network_id" {
  description = "ID of the Azure Virtual Network"
  value       = module.network.virtual_network_id
}

output "subnet_id" {
  description = "ID of the Azure Subnet"
  value       = module.network.subnet_id
}

output "network_security_group_id" {
  description = "ID of the Network Security Group"
  value       = module.network.network_security_group_id
}

output "network_interface_id" {
  description = "ID of the Network Interface"
  value       = module.network.network_interface_id
}

output "vm_name" {
  description = "Name of the application VM"
  value       = module.compute.virtual_machine_name
}

output "vm_id" {
  description = "ID of the application VM"
  value       = module.compute.virtual_machine_id
}

output "vm_admin_username" {
  description = "Administrator username of the application VM"
  value       = module.compute.admin_username
}

output "vm_public_ip" {
  description = "Public IP address of the application VM"
  value       = module.network.public_ip_address
}

output "application_url" {
  description = "URL of the Node.js application"
  value       = "http://${module.network.public_ip_address}"
}
