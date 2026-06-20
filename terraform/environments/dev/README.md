# terraform/environments/dev

This folder defines the development infrastructure stack.

## Contents

- `backend.hcl` and `backend.tf` for backend wiring
- `main.tf` for the actual dev infrastructure resources
- `variables.tf` for the inputs the stack expects
- `outputs.tf` for values returned by the stack
- `terraform.tfvars.example` for sample values that can be copied locally
- `backend.hcl.example` for a non-sensitive backend template

## Purpose

Dev is the active working environment used to test infrastructure changes before they are promoted.
Changes should be validated here before they are copied to Prod.

## What This Environment Is For

- Testing infrastructure changes safely
- Confirming Terraform logic before production review
- Iterating on add-ons, backend changes, and resource sizing

## What To Expect

- Fast feedback over strict production controls
- Example values instead of real secrets
- Outputs that help later layers or workflows chain correctly

## Notes

- Use the matching backend configuration when initializing Terraform.
- Keep the example values generic.
- Do not store secrets in this folder.
- Treat anything here as shareable documentation except for values that would normally be injected at runtime.
