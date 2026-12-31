# 1. Create Virtual Network
resource "azurerm_virtual_network" "main" {
  name                = "vnet-nodejs-${var.environment}"
  address_space       = var.vnet_address_space
  location            = var.location
  resource_group_name = var.resource_group_name

  tags = {
    Environment = var.environment
    Project     = "NodeJS-CICD"
    ManagedBy   = "Terraform"
  }
}

# 2. Create Subnet
resource "azurerm_subnet" "main" {
  name                 = "snet-nodejs-${var.environment}"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = var.subnet_address_prefix
}

# 3. Create Network Security Group
resource "azurerm_network_security_group" "main" {
  name                = "nsg-nodejs-${var.environment}"
  location            = var.location
  resource_group_name = var.resource_group_name

  tags = {
    Environment = var.environment
    Project     = "NodeJS-CICD"
    ManagedBy   = "Terraform"
  }
}

# 4. Allow SSH only from your public IP
resource "azurerm_network_security_rule" "ssh" {
  name                        = "Allow-SSH"
  priority                    = 1000
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = var.allowed_ssh_cidr
  destination_address_prefix  = "*"
  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.main.name
}

# 5. Allow public HTTP traffic
resource "azurerm_network_security_rule" "http" {
  name                        = "Allow-HTTP"
  priority                    = 1010
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "80"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.main.name
}

# 6. Create Static Public IP
resource "azurerm_public_ip" "main" {
  name                = "pip-nodejs-${var.environment}"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"

  tags = {
    Environment = var.environment
    Project     = "NodeJS-CICD"
    ManagedBy   = "Terraform"
  }
}

# 7. Create Network Interface
resource "azurerm_network_interface" "main" {
  name                = "nic-nodejs-${var.environment}"
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.main.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.main.id
  }

  tags = {
    Environment = var.environment
    Project     = "NodeJS-CICD"
    ManagedBy   = "Terraform"
  }
}

# 8. Associate Network Security Group with NIC
resource "azurerm_network_interface_security_group_association" "main" {
  network_interface_id      = azurerm_network_interface.main.id
  network_security_group_id = azurerm_network_security_group.main.id
}
