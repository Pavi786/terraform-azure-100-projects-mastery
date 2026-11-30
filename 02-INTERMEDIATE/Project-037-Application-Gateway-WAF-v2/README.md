# Project-037-Application-Gateway-WAF-v2

## Objective
Layer 7 Application Gateway with Web Application Firewall (WAF) v2 protection.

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
