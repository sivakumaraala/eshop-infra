# terraform/addons

This folder contains Terraform for platform add-ons.

## Purpose

Use this layer for shared cluster services and supporting components that are not part of the application workloads.
These are typically services that support the cluster or GitOps flow rather than the business app itself.

## Contents

- `main.tf` - add-on resources shared by the stack
- `locals.tf` - shared values for the add-on layer
- `providers.tf` - provider setup
- `variables.tf` - inputs accepted by the add-on layer
- `outputs.tf` - values exported by the add-on layer
- `versions.tf` - Terraform and provider version constraints
- `environments/dev` and `environments/prod` - environment-specific add-on stacks

## Examples Of Add-Ons

Depending on the stack, this layer may include:

- Cluster services needed by GitOps
- Supporting controllers
- Platform-level integrations
- Other shared services that are not tied to a single app

## How To Use This Folder

- Put reusable add-on logic here
- Put environment-specific settings in the matching environment folder
- Keep app workloads out of this layer

## Notes

- Keep add-ons separated from the app infrastructure when possible.
- Review changes carefully because add-ons often affect the whole cluster.
- Keep any sample variables or documentation free of secret values.
