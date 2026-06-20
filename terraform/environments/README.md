# terraform/environments

This folder contains the Terraform environments for the project.

## Layout

- `dev` - development environment
- `prod` - production environment

## Purpose

Each environment folder describes the infrastructure for that stage of the platform.
The goal is to keep Dev flexible for iteration and Prod controlled for release.

## Typical Contents

- `backend.hcl` - backend configuration used during `terraform init`
- `backend.hcl.example` - example backend configuration without sensitive values
- `backend.tf` - backend wiring in Terraform code
- `main.tf` - actual infrastructure resources
- `variables.tf` - inputs accepted by the environment
- `outputs.tf` - values exported by the environment
- `terraform.tfvars.example` - example variable values for local use

## How The Environments Differ

- Dev is used for iteration and testing
- Prod should match Dev structurally but use stricter change control
- Environment-specific values should live in the corresponding environment folder only

## Notes

- Use Dev as the working reference for Prod.
- Keep backend and variable values environment-specific.
- Keep examples safe to share and free of secret values.
