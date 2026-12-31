output "resource_group_name" {
  description = "Resource group containing Terraform state storage"
  value       = data.azurerm_resource_group.state.name
}

output "storage_account_name" {
  description = "Azure Storage Account name"
  value       = azurerm_storage_account.state.name
}

output "container_name" {
  description = "Blob container name for Terraform state"
  value       = azurerm_storage_container.state.name
}

output "storage_account_id" {
  description = "Azure Storage Account resource ID"
  value       = azurerm_storage_account.state.id
}
