# terraform/addons/environments

This folder contains environment-specific Terraform for platform add-ons.

## Layout

- `dev` - add-ons for development
- `prod` - add-ons for production

## Purpose

These folders describe how supporting cluster services are installed for each environment.
The point is to keep add-on differences explicit between environments.

## Typical Contents

- Backend configuration files
- Main Terraform entry points
- Variable definitions
- Example tfvars for local use

## Notes

- Keep environment differences explicit.
- Do not document sensitive backend data here.
- Keep the folder names and environment names aligned with the rest of the repo.
