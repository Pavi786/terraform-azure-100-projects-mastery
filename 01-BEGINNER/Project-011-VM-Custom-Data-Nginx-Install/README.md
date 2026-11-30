# Project-011-VM-Custom-Data-Nginx-Install

## Objective
Bootstrapping Linux VMs with custom_data Nginx web server and health checks.

## Architecture Tier
- **Phase**: `01-BEGINNER`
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
