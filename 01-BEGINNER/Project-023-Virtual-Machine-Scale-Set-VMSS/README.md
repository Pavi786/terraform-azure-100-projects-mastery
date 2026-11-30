# Project-023-Virtual-Machine-Scale-Set-VMSS

## Objective
Elastic horizontal auto-scaling VMSS with rolling upgrade policies.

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
