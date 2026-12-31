variable "location" {
  description = "Azure region for Terraform state storage"
  type        = string
  default     = "eastus"
}

variable "resource_group_name" {
  description = "Resource group for Terraform state storage"
  type        = string
  default     = "rg-nodejs-tfstate"
}

variable "storage_account_prefix" {
  description = "Prefix for the globally unique storage account name"
  type        = string
  default     = "stnodejstf"
}

variable "container_name" {
  description = "Blob container to store Terraform state"
  type        = string
  default     = "tfstate"
}
