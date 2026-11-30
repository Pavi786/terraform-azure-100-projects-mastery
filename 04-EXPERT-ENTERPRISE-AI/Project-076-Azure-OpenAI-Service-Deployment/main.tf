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
  type    = string
  default = "southeastasia"
}

variable "environment" {
  type    = string
  default = "dev"
}

resource "azurerm_resource_group" "ai_rg" {
  name     = "rg-ai-services-${var.environment}"
  location = var.location
  tags = {
    Environment = var.environment
    Workload    = "Enterprise-AI"
    ManagedBy   = "Terraform"
  }
}

resource "azurerm_cognitive_account" "openai" {
  name                          = "cog-openai-${var.environment}-p076"
  location                      = azurerm_resource_group.ai_rg.location
  resource_group_name           = azurerm_resource_group.ai_rg.name
  kind                          = "OpenAI"
  sku_name                      = "S0"
  public_network_access_enabled = false

  network_acls {
    default_action = "Deny"
  }

  tags = azurerm_resource_group.ai_rg.tags
}

output "openai_endpoint" {
  value = azurerm_cognitive_account.openai.endpoint
}

output "openai_id" {
  value = azurerm_cognitive_account.openai.id
}
