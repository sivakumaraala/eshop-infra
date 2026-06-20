# terraform/addons-bootstrap/environments/dev

This folder defines the bootstrap layer for development add-ons.

## Contents

- `backend.hcl` and `backend.tf` for backend wiring
- `main.tf` for the dev bootstrap logic
- `variables.tf` for input values
- `terraform.tfvars.example` for example values
- `backend.hcl.example` for a safe backend template

## Purpose

This prepares the development environment so add-on installation can be managed by Terraform.
It is the starting point for installing or managing dev support services.

## What To Expect

- Development-focused settings
- Example values only
- Outputs that help the add-ons layer continue the workflow

## Notes

- Use generic example values only.
- Keep sensitive data in external secret storage.
- Keep the documentation descriptive but non-sensitive.
