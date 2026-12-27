# Display Resource Group name
output "resource_group_name" {
  description = "Azure Resource Group name"
  value       = azurerm_resource_group.rg.name
}

# Display ACR name
output "acr_name" {
  description = "Azure Container Registry name"
  value       = azurerm_container_registry.acr.name
}

# Display ACR login server
output "acr_login_server" {
  description = "Azure Container Registry login URL"
  value       = azurerm_container_registry.acr.login_server
}

# Display AKS name
output "aks_name" {
  description = "Azure Kubernetes Service name"
  value       = azurerm_kubernetes_cluster.aks.name
}

# Display AKS resource ID
output "aks_id" {
  description = "Azure Kubernetes Service resource ID"
  value       = azurerm_kubernetes_cluster.aks.id
}