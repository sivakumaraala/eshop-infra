# terraform/addons-bootstrap

This folder contains the bootstrap Terraform layer for add-ons.

## Purpose

It prepares the platform so the add-on stack can be installed cleanly and consistently.
Think of it as the setup layer for the add-ons layer.

## Contents

- `main.tf` - the bootstrap logic for add-on installation
- `locals.tf` - shared values for the bootstrap layer
- `providers.tf` - provider configuration
- `variables.tf` - inputs required to bootstrap add-ons
- `outputs.tf` - values exported to later steps
- `versions.tf` - version constraints
- `environments/dev` and `environments/prod` - environment-specific bootstrap stacks

## Notes

- Keep this layer small and focused.
- Avoid putting application-level concerns here.
- Use it only for the resources that are required to get add-ons running.
- Keep the documentation generic and free of sensitive data.
