# Project-096-Ephemeral-PR-Environments-Auto-Destroy

## Objective
Automated on-demand staging environments with automated teardown triggers.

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
