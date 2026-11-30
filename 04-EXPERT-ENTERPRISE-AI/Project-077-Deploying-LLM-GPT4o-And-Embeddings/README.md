# Project-077-Deploying-LLM-GPT4o-And-Embeddings

## Objective
Automating deployment of GPT-4o and text-embedding-3 models via Terraform.

## Architecture Tier
- **Phase**: `04-EXPERT-ENTERPRISE-AI`
- **Cloud Provider**: Microsoft Azure (`azurerm`)
- **Key Concepts**: Production HCL, CAF Naming Standards, Least Privilege Security.

## Files
- `main.tf`: Core infrastructure definition.
- `variables.tf`: Parameterized input specifications.
- `outputs.tf`: Exported attributes and endpoints.
- `terraform.tfvars.example`: Example variable definitions.

## Deployment Instructions
```powershell
terraform init
terraform plan
terraform apply
```
