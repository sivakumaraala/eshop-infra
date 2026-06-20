# terraform/addons/environments/prod

This folder defines the production add-on stack.

## Contents

- `backend.hcl` and `backend.tf` for backend wiring
- `main.tf` for the production add-ons
- `variables.tf` for input values
- `terraform.tfvars.example` for example values
- `backend.hcl.example` for a safe backend template
- `outputs.tf` if the add-on layer needs to export values

## Purpose

Prod add-ons provide the supporting services used by the production environment.
This folder should stay aligned with Dev in structure but follow production review rules.

## What To Expect

- Production-safe configuration choices
- Controlled changes through plan and apply
- No secret values in the repository or in documentation

## Notes

- Review any change carefully because it can affect shared platform services.
- Keep secrets out of the repository.
- Keep the documentation descriptive without exposing runtime values.
