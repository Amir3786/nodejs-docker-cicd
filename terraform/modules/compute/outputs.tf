output "virtual_machine_id" {
  description = "ID of the Azure Linux virtual machine"
  value       = azurerm_linux_virtual_machine.main.id
}

output "virtual_machine_name" {
  description = "Name of the Azure Linux virtual machine"
  value       = azurerm_linux_virtual_machine.main.name
}

output "admin_username" {
  description = "Linux administrator username"
  value       = azurerm_linux_virtual_machine.main.admin_username
}
