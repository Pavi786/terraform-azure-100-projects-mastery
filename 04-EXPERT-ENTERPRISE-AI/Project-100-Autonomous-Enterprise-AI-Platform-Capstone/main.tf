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
  default = "prod"
}

# 1. Resource Group
resource "azurerm_resource_group" "ai_platform" {
  name     = "rg-enterprise-ai-platform-${var.environment}"
  location = var.location
  tags = {
    Architecture = "Hub-and-Spoke"
    Workload     = "Enterprise-GenAI"
    ManagedBy    = "Terraform"
    Environment  = var.environment
  }
}

# 2. Central Hub Network
resource "azurerm_virtual_network" "hub" {
  name                = "vnet-hub-connectivity"
  location            = azurerm_resource_group.ai_platform.location
  resource_group_name = azurerm_resource_group.ai_platform.name
  address_space       = ["10.0.0.0/16"]
  tags                = azurerm_resource_group.ai_platform.tags
}

resource "azurerm_subnet" "firewall_subnet" {
  name                 = "AzureFirewallSubnet"
  resource_group_name  = azurerm_resource_group.ai_platform.name
  virtual_network_name = azurerm_virtual_network.hub.name
  address_prefixes     = ["10.0.1.0/24"]
}

resource "azurerm_subnet" "bastion_subnet" {
  name                 = "AzureBastionSubnet"
  resource_group_name  = azurerm_resource_group.ai_platform.name
  virtual_network_name = azurerm_virtual_network.hub.name
  address_prefixes     = ["10.0.2.0/24"]
}

# 3. AI Workload Spoke Network
resource "azurerm_virtual_network" "ai_spoke" {
  name                = "vnet-spoke-ai-workloads"
  location            = azurerm_resource_group.ai_platform.location
  resource_group_name = azurerm_resource_group.ai_platform.name
  address_space       = ["10.1.0.0/16"]
  tags                = azurerm_resource_group.ai_platform.tags
}

resource "azurerm_subnet" "ai_endpoints" {
  name                 = "snet-private-endpoints"
  resource_group_name  = azurerm_resource_group.ai_platform.name
  virtual_network_name = azurerm_virtual_network.ai_spoke.name
  address_prefixes     = ["10.1.1.0/24"]
}

resource "azurerm_subnet" "ai_compute" {
  name                 = "snet-ai-inference"
  resource_group_name  = azurerm_resource_group.ai_platform.name
  virtual_network_name = azurerm_virtual_network.ai_spoke.name
  address_prefixes     = ["10.1.2.0/24"]
}

# 4. Hub-Spoke VNet Peering
resource "azurerm_virtual_network_peering" "hub_to_spoke" {
  name                         = "peer-hub-to-ai"
  resource_group_name          = azurerm_resource_group.ai_platform.name
  virtual_network_name         = azurerm_virtual_network.hub.name
  remote_virtual_network_id    = azurerm_virtual_network.ai_spoke.id
  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
}

resource "azurerm_virtual_network_peering" "spoke_to_hub" {
  name                         = "peer-ai-to-hub"
  resource_group_name          = azurerm_resource_group.ai_platform.name
  virtual_network_name         = azurerm_virtual_network.ai_spoke.name
  remote_virtual_network_id    = azurerm_virtual_network.hub.id
  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
}

# 5. Azure OpenAI Service (Zero Public Access)
resource "azurerm_cognitive_account" "openai" {
  name                          = "cog-openai-${var.environment}-platform"
  location                      = azurerm_resource_group.ai_platform.location
  resource_group_name           = azurerm_resource_group.ai_platform.name
  kind                          = "OpenAI"
  sku_name                      = "S0"
  public_network_access_enabled = false

  network_acls {
    default_action = "Deny"
  }

  tags = azurerm_resource_group.ai_platform.tags
}

# 6. Model Deployments: GPT-4o & Text Embedding 3
resource "azurerm_cognitive_deployment" "gpt4o" {
  name                 = "gpt-4o"
  cognitive_account_id = azurerm_cognitive_account.openai.id

  model {
    format  = "OpenAI"
    name    = "gpt-4o"
    version = "2024-05-13"
  }

  scale {
    type = "Standard"
  }
}

# 7. Private DNS & Private Endpoint for Azure OpenAI
resource "azurerm_private_dns_zone" "openai_dns" {
  name                = "privatelink.openai.azure.com"
  resource_group_name = azurerm_resource_group.ai_platform.name
  tags                = azurerm_resource_group.ai_platform.tags
}

resource "azurerm_private_dns_zone_virtual_network_link" "link_hub" {
  name                  = "link-hub-openai-dns"
  resource_group_name   = azurerm_resource_group.ai_platform.name
  private_dns_zone_name = azurerm_private_dns_zone.openai_dns.name
  virtual_network_id    = azurerm_virtual_network.hub.id
}

resource "azurerm_private_dns_zone_virtual_network_link" "link_spoke" {
  name                  = "link-spoke-openai-dns"
  resource_group_name   = azurerm_resource_group.ai_platform.name
  private_dns_zone_name = azurerm_private_dns_zone.openai_dns.name
  virtual_network_id    = azurerm_virtual_network.ai_spoke.id
}

resource "azurerm_private_endpoint" "pe_openai" {
  name                = "pe-openai-spoke"
  location            = azurerm_resource_group.ai_platform.location
  resource_group_name = azurerm_resource_group.ai_platform.name
  subnet_id           = azurerm_subnet.ai_endpoints.id

  private_service_connection {
    name                           = "psc-openai"
    private_connection_resource_id = azurerm_cognitive_account.openai.id
    is_manual_connection           = false
    subresource_names              = ["account"]
  }

  private_dns_zone_group {
    name                 = "dns-group-openai"
    private_dns_zone_ids = [azurerm_private_dns_zone.openai_dns.id]
  }

  tags = azurerm_resource_group.ai_platform.tags
}

output "hub_vnet_id" {
  value = azurerm_virtual_network.hub.id
}

output "ai_spoke_vnet_id" {
  value = azurerm_virtual_network.ai_spoke.id
}

output "openai_private_endpoint_ip" {
  value = azurerm_private_endpoint.pe_openai.private_service_connection[0].private_ip_address
}
