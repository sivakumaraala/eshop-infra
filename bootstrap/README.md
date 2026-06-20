# bootstrap

This folder contains the bootstrap Terraform configuration.

## Purpose

The bootstrap layer defines the baseline infrastructure needed before the rest of the platform can be managed.
It exists so the cluster foundation can be created once and then used by the rest of the Terraform stack.

## Contents

- `main.tf` - the top-level bootstrap resources and their wiring
- `locals.tf` - shared values used across the bootstrap layer
- `providers.tf` - provider configuration for the bootstrap stack
- `variables.tf` - inputs expected by the bootstrap layer
- `outputs.tf` - values returned for later layers to consume
- `versions.tf` - Terraform and provider version constraints

## How To Read This Folder

- `main.tf` shows what bootstrap resources are created
- `variables.tf` shows which values must be supplied at runtime
- `outputs.tf` shows what later layers can reuse
- `locals.tf` keeps repeated values in one place

## Notes

- Keep this layer small and stable.
- Use it for foundational resources only.
- Do not document or commit sensitive values here.
- If a value is environment-specific, keep it in the matching environment folder instead of here.
