# Project-090-TFLint-Azure-Ruleset-Compliance

## Objective
Validating Azure naming conventions, deprecations, and parameter errors.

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
