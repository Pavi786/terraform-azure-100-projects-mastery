# Project-068-Azure-Policy-As-Code-Governance

## Objective
Enforcing guardrails: mandatory tags, permitted SKUs, and encrypted storage.

## Architecture Tier
- **Phase**: `03-ADVANCED`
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
