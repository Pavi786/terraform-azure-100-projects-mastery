# Project-092-Policy-As-Code-OPA-Rego-For-Azure

## Objective
Open Policy Agent (OPA) gatekeeper enforcing encryption and blocking public IPs.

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
