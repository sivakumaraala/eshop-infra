# terraform/addons-bootstrap/environments/prod

This folder defines the bootstrap layer for production add-ons.

## Contents

- `backend.hcl` and `backend.tf` for backend wiring
- `main.tf` for the production bootstrap logic
- `variables.tf` for input values
- `terraform.tfvars.example` for example values
- `backend.hcl.example` for a safe backend template

## Purpose

This prepares the production environment so add-on installation can be managed by Terraform.
It should remain close in structure to Dev but follow production approval practices.

## What To Expect

- Production-oriented backend setup
- Example values only
- Controlled changes that feed the add-ons layer

## Notes

- Treat this folder as production change-controlled infrastructure.
- Keep all sensitive values out of the repository.
- Keep the documentation focused on structure and workflow, not on actual credentials or endpoints.
