# Define the Terraform configuration
terraform {

  # Require Terraform version 1.6 or newer
  required_version = ">= 1.6.0"

  # Configure the providers required by this project
  required_providers {

    # Azure Resource Manager provider
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.16.0"
    }

    # Generate a unique suffix for the registry name
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

# Configure the Azure provider
provider "azurerm" {

  # Target the Azure subscription supplied in variables.tf
  subscription_id = var.subscription_id

  # Enable the provider's default features
  features {}
}