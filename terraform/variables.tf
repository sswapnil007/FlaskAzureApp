# Azure Subscription ID
variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

# Azure region
variable "location" {
  description = "Azure region for resource deployment"
  type        = string
  default     = "eastus"
}

# Resource Group name
variable "resource_group_name" {
  description = "Name of the Azure Resource Group"
  type        = string
  default     = "rg-flask-devops"
}

# AKS cluster name
variable "aks_name" {
  description = "Name of the AKS cluster"
  type        = string
  default     = "aks-flask-devops"
}

# AKS node count
variable "node_count" {
  description = "Number of AKS worker nodes"
  type        = number
  default     = 2
}

# AKS VM size
variable "vm_size" {
  description = "Virtual machine size for AKS nodes"
  type        = string
  default     = "Standard_D2s_v5"
}