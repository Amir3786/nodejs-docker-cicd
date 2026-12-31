variable "location" {
  description = "Azure region for infrastructure deployment"
  type        = string
  default     = "centralindia"
}

variable "resource_group_name" {
  description = "Name of the Terraform resource group"
  type        = string
  default     = "rg-nodejs-terraform"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "test"
}

variable "vm_name" {
  description = "Name of the Azure virtual machine"
  type        = string
  default     = "vm-nodejs-app"
}

variable "vm_size" {
  description = "Azure virtual machine size"
  type        = string
  default     = "Standard_B2s"
}

variable "admin_username" {
  description = "Linux administrator username"
  type        = string
  default     = "devops"
}

variable "ssh_public_key" {
  description = "SSH public key for VM authentication"
  type        = string
  sensitive   = true
}

variable "vnet_address_space" {
  description = "Virtual network address space"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnet_address_prefix" {
  description = "Subnet address prefix"
  type        = list(string)
  default     = ["10.0.1.0/24"]
}

variable "allowed_ssh_cidr" {
  description = "Public IP CIDR allowed to access SSH"
  type        = string
}
