terraform {
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.90"
    }
  }
}

provider "azurerm" {
  features {}
}

variable "location" {
  type        = string
  description = "Target Azure region"
  default     = "southeastasia"
}

variable "environment" {
  type        = string
  description = "Environment identifier"
  default     = "dev"
}

resource "azurerm_resource_group" "rg" {
  name     = "rg-terraform-mastery-${var.environment}-001"
  location = var.location

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
    Project     = "Azure-100-Mastery"
    Lab         = "Project-001"
  }
}

output "resource_group_id" {
  value = azurerm_resource_group.rg.id
}

output "resource_group_name" {
  value = azurerm_resource_group.rg.name
}
