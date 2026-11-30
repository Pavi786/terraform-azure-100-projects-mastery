# Terraform Azure 100-Project Complete Mastery Lab & Enterprise AI Hub-Spoke

[![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.5.0-623CE4?logo=terraform&logoColor=white)](https://www.terraform.io)
[![Azure Provider](https://img.shields.io/badge/azurerm-%7E%3E3.90-0078D4?logo=microsoftazure&logoColor=white)](https://registry.terraform.io/providers/hashicorp/azurerm/latest)
[![Enterprise AI](https://img.shields.io/badge/Workload-Enterprise%20AI%20%26%20GenAI-00A4EF?logo=openai&logoColor=white)](https://azure.microsoft.com/en-us/products/ai-services/openai-service)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

> Complete enterprise-grade curriculum of **100 Hands-on Microsoft Azure Projects** implemented in Terraform (HCL), designed for DevOps Engineers, Cloud Architects, and Platform Engineers. Covers everything from fundamental Azure Resource Groups and VNets to **Multi-Spoke Enterprise AI architectures (Azure OpenAI GPT-4o, Vector AI Search, Azure ML, Private Endpoints, and Azure Firewall)**.

---

## 🗺️ Master Project Matrix (001–100)

| Phase | Project Range | Focus Domain | Key Technologies |
| :--- | :--- | :--- | :--- |
| **01-BEGINNER** | `001–025` | Azure Foundation & HCL Syntax | Resource Groups, Storage Accounts, Linux/Windows VMs, NSGs, Variables, Outputs, Locals, `count`, `for_each`, Dynamic Blocks, Managed Identities |
| **02-INTERMEDIATE** | `026–050` | PaaS, Databases & Reusable Modules | Reusable VNet & VMSS Modules, Azure SQL, PostgreSQL, App Services, Functions, Hub & Spoke Basics, Bastion, App Gateway WAF v2, Key Vault RBAC |
| **03-ADVANCED** | `051–075` | Security, Networking & AKS | Remote State Blob Leases, Private Endpoints, Azure Firewall Premium, UDR Forced Tunneling, AKS Managed Kubernetes, Azure CNI, Custom RBAC, Policy-as-Code |
| **04-EXPERT-ENTERPRISE-AI** | `076–100` | Enterprise AI Workloads & Governance | Azure OpenAI (GPT-4o), AI Search, Azure ML Workspaces, GPU Clusters, Private RAG Pipelines, Landing Zones, Azure DevOps & GitHub Actions OIDC CI/CD |

---

## 🏛️ Featured Architecture: Enterprise AI Hub-and-Spoke (Project 100)

```text
                                  [ CORPORATE NETWORK / ON-PREMISES ]
                                                  │
                                    (ExpressRoute / VPN Gateway)
                                                  │
                                                  ▼
     ┌─────────────────────────────────────────────────────────────────────────────────────────┐
     │                                     CENTRAL HUB                                         │
     │  Azure: Hub VNet (10.0.0.0/16)                                                          │
     │  ├── Azure Firewall Premium (TLS Inspection, IDPS, Application Rules)                   │
     │  ├── Azure Bastion (Browser-based zero-exposure jumpbox)                                │
     │  └── Private DNS Resolver (privatelink.openai.azure.com)                                │
     └──────────────────────────┬─────────────────────────────────────┬────────────────────────┘
                                │                                     │
                 VNet Peering (Forwarded Traffic)      VNet Peering (Forwarded Traffic)
                                │                                     │
                                ▼                                     ▼
     ┌────────────────────────────────────────┐     ┌──────────────────────────────────────────┐
     │         SPOKE 1: AI CORE ENGINE        │     │         SPOKE 2: RAG & VECTOR DATA       │
     │  VNet: 10.1.0.0/16                     │     │  VNet: 10.2.0.0/16                       │
     │  ├── Azure OpenAI (GPT-4o, Embeddings) │     │  ├── Azure AI Search (Vector DB)         │
     │  ├── Private Endpoint Interface        │     │  ├── Azure Cosmos DB NoSQL               │
     │  └── Managed Identities (Zero Secrets) │     │  └── Azure Data Lake Storage Gen2        │
     │   *Default Deny Ingress. Egress via Hub*│    │   *Encrypted with Customer-Managed Keys*  │
     └────────────────────────────────────────┘     └──────────────────────────────────────────┘
```

---

## 📂 Repository Structure

```text
terraform-azure-100-projects-mastery/
├── 01-BEGINNER/                          # Projects 001–025
│   ├── Project-001-Create-Your-First-Azure-Resource-Group/
│   └── ...
├── 02-INTERMEDIATE/                      # Projects 026–050
│   ├── Project-035-Hub-And-Spoke-VNet-Topology/
│   └── ...
├── 03-ADVANCED/                          # Projects 051–075
│   ├── Project-058-Azure-Firewall-Premium-Deployment/
│   ├── Project-061-AKS-Managed-Kubernetes-Cluster/
│   └── ...
├── 04-EXPERT-ENTERPRISE-AI/              # Projects 076–100
│   ├── Project-076-Azure-OpenAI-Service-Deployment/
│   ├── Project-078-Azure-AI-Search-Semantic-Vector-DB/
│   ├── Project-082-End-To-End-Enterprise-RAG-Private-Pipeline/
│   ├── Project-094-Azure-DevOps-Terraform-Pipeline-OIDC/
│   ├── Project-095-GitHub-Actions-Azure-OIDC-Pipeline/
│   └── Project-100-Autonomous-Enterprise-AI-Platform-Capstone/
├── 05-REUSABLE-MODULES/
│   ├── vnet/
│   ├── vmss/
│   ├── private-endpoint/
│   └── azure-openai/
├── 07-REAL-TIME-CASE-STUDIES/
│   ├── ENTERPRISE-AI-HUB-SPOKE/
│   ├── AZURE-LANDING-ZONE/
│   └── DEVOPS-CICD-OIDC/
├── README.md
├── versions.tf
└── .gitignore
```

---

## ⚡ Quick Start: Deploying Project 100 (Enterprise AI Capstone)

### 1. Prerequisites
- [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) installed and logged in: `az login`
- [Terraform CLI](https://www.terraform.io/downloads) >= 1.5.0

### 2. Execution
```powershell
cd 04-EXPERT-ENTERPRISE-AI/Project-100-Autonomous-Enterprise-AI-Platform-Capstone

# Initialize Azure provider
terraform init

# Plan and review security posture
terraform plan

# Deploy infrastructure
terraform apply
```

---

## 🛡️ Enterprise Security & Compliance Highlights
1. **Zero Public Endpoints**: Azure OpenAI and data layer resources disable public network access (`public_network_access_enabled = false`).
2. **Private Link Everywhere**: In-VNet communication routes exclusively via `azurerm_private_endpoint` and `privatelink` DNS zones.
3. **Passwordless Workload Identity**: Uses User-Assigned Managed Identities and Azure AD RBAC instead of hardcoded connection strings.
4. **Defense-in-Depth Inspection**: Hub Azure Firewall inspects all north-south and east-west transit traffic with UDR forced tunneling.

---

## 👤 Author & Maintainer
- **Pavithran S** - [GitHub @Pavi786](https://github.com/Pavi786)
