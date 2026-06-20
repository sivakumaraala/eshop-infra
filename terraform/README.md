# terraform

This folder contains the main Terraform layout for the platform.

## Purpose

It groups the reusable Terraform configuration and the environment-specific stacks used by the project.
Think of it as the main Terraform workspace for the platform.

## Subfolders

- `environments/dev` - development stack
- `environments/prod` - production stack
- `addons` - platform add-ons
- `addons-bootstrap` - bootstrap layer for add-ons

## File Roles

The root Terraform files are shared building blocks:

- `main.tf` - the core Terraform logic used across the stack
- `locals.tf` - shared calculated values
- `providers.tf` - provider setup and aliases
- `variables.tf` - inputs that are reused by child stacks
- `outputs.tf` - outputs exported to callers or later steps
- `versions.tf` - version constraints for Terraform and providers

## Workflow

- Use the root layer when you need shared infrastructure logic
- Use environment folders when a change belongs only to dev or prod
- Use add-ons folders when the change installs cluster services rather than app workloads

## Notes

- Keep shared Terraform logic here when it is reused by more than one environment.
- Keep environment-specific values inside the matching environment folder.
- Avoid hard-coding backend details, secret values, or environment credentials in documentation.
