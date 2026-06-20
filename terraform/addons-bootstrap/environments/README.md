# terraform/addons-bootstrap/environments

This folder contains environment-specific bootstrap configuration for add-ons.

## Layout

- `dev` - bootstrap configuration for development add-ons
- `prod` - bootstrap configuration for production add-ons

## Notes

- Keep the environment boundaries clear.
- Do not include secrets or secret values in these files or in their documentation.
- Match the naming and structure used by the rest of the Terraform tree.
