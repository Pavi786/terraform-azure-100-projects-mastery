# Project-048-Web-App-Deployment-Slots

## Objective
Zero-downtime blue-green deployments using staging slots and slot swapping.

## Architecture Tier
- **Phase**: `02-INTERMEDIATE`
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
