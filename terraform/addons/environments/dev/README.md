# terraform/addons/environments/dev

This folder defines the development add-on stack.

## Contents

- `backend.hcl` and `backend.tf` for backend wiring
- `main.tf` for the dev add-ons
- `variables.tf` for input values
- `terraform.tfvars.example` for example values
- `backend.hcl.example` for a safe backend template
- `outputs.tf` if the add-on layer needs to export values

## Purpose

Dev add-ons provide the supporting services used by the development environment.
This layer is usually where the team iterates on cluster support services before mirroring them in Prod.

## What To Expect

- Development-focused settings
- Example values rather than sensitive data
- Outputs that can be consumed by later steps or operators

## Notes

- This is the working add-on layer for testing changes.
- Keep example values generic and non-sensitive.
- Keep documentation focused on the shape of the infrastructure, not on real credentials or backend values.
