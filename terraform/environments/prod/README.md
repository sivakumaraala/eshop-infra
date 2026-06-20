# terraform/environments/prod

This folder defines the production infrastructure stack.

## Contents

- `backend.hcl` and `backend.tf` for backend wiring
- `main.tf` for the production infrastructure resources
- `variables.tf` for the inputs the stack expects
- `outputs.tf` for values returned by the stack
- `terraform.tfvars.example` for sample values that can be copied locally
- `backend.hcl.example` for a non-sensitive backend template

## Purpose

Prod mirrors the same infrastructure patterns as Dev but should be handled with stricter review and approval.
The folder should stay structurally aligned with Dev so changes are easy to reason about.

## What This Environment Is For

- Running the production-ready infrastructure stack
- Keeping the production version of the backend and supporting resources
- Applying controlled updates with approval gates

## What To Expect

- Same Terraform shape as Dev, but tighter operational controls
- Example values rather than committed secrets
- More conservative review before any apply

## Notes

- Treat production plans as change-controlled work.
- Keep all sensitive values out of the repository.
- Use approval gates before applying production changes.
- Prefer clear, traceable changes over broad multi-purpose edits.
