# --------------------------------------------------
# 1. Generate a unique ACR registry name
# --------------------------------------------------

# Generate a random hexadecimal suffix
resource "random_id" "acr_suffix" {

  # Generate 4 random bytes (8 hexadecimal characters)
  byte_length = 4
}


# --------------------------------------------------
# 2. Create Azure Resource Group
# --------------------------------------------------

resource "azurerm_resource_group" "rg" {

  # Resource Group name
  name = var.resource_group_name

  # Azure region
  location = var.location

  # Resource tags
  tags = {
    Environment = "Dev"
    Project     = "Flask-Azure-DevOps"
  }
}


# --------------------------------------------------
# 3. Create Azure Container Registry
# --------------------------------------------------

resource "azurerm_container_registry" "acr" {

  # Create a unique registry name
  name = "flaskdevops${random_id.acr_suffix.hex}"

  # Place ACR inside the resource group
  resource_group_name = azurerm_resource_group.rg.name

  # Use the resource group's Azure region
  location = azurerm_resource_group.rg.location

  # Use Basic pricing tier
  sku = "Basic"

  # Disable registry administrator credentials
  admin_enabled = false

  # Resource tags
  tags = {
    Environment = "Dev"
    Project     = "Flask-Azure-DevOps"
  }
}


# --------------------------------------------------
# 4. Create Azure Kubernetes Service
# --------------------------------------------------

# Create Azure Kubernetes Service
resource "azurerm_kubernetes_cluster" "aks" {

  # AKS cluster name
  name = var.aks_name

  # Azure deployment region
  location = azurerm_resource_group.rg.location

  # Resource Group name
  resource_group_name = azurerm_resource_group.rg.name

  # Kubernetes DNS prefix
  dns_prefix = "flaskdevops"

  # Configure AKS node provisioning
  node_provisioning_profile {
    mode = "Manual"
  }

  # Configure Kubernetes worker nodes
  default_node_pool {

    # Node pool name
    name = "default"

    # Create two worker nodes
    node_count = var.node_count

    # Azure VM size
    vm_size = var.vm_size

    # Use Virtual Machine Scale Sets
    type = "VirtualMachineScaleSets"
  }

  # Enable managed identity
  identity {
    type = "SystemAssigned"
  }

  # Resource tags
  tags = {
    Environment = "Dev"
    Project     = "Flask-Azure-DevOps"
  }
}



# --------------------------------------------------
# 5. Grant AKS permission to pull images from ACR
# --------------------------------------------------

resource "azurerm_role_assignment" "aks_acr_pull" {

  # Assign permission at the ACR resource level
  scope = azurerm_container_registry.acr.id

  # Allow container image pulls
  role_definition_name = "AcrPull"

  # Assign permission to the AKS kubelet identity
  principal_id = azurerm_kubernetes_cluster.aks.kubelet_identity[0].object_id

  # Treat the principal as a service principal
  principal_type = "ServicePrincipal"

}