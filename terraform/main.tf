# Create Azure Resource Group
resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location

  tags = {
    Environment = var.environment
    Project     = "NodeJS-CICD"
    ManagedBy   = "Terraform"
  }
}

# Call Network Module
module "network" {
  source = "./modules/network"

  resource_group_name   = azurerm_resource_group.main.name
  location              = var.location
  environment           = var.environment
  vnet_address_space    = var.vnet_address_space
  subnet_address_prefix = var.subnet_address_prefix
  allowed_ssh_cidr      = var.allowed_ssh_cidr
}

# Call Compute Module
module "compute" {
  source = "./modules/compute"

  resource_group_name  = azurerm_resource_group.main.name
  location             = var.location
  environment          = var.environment
  vm_name              = var.vm_name
  vm_size              = var.vm_size
  admin_username       = var.admin_username
  ssh_public_key       = var.ssh_public_key
  network_interface_id = module.network.network_interface_id
}
