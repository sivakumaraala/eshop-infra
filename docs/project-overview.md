# Project Overview

This document explains the infrastructure repository from a DevOps perspective.
It keeps the guidance non-sensitive and focused on how the platform is built and recovered.

## Architecture Diagram

![DevOps Architecture View](../img/devops-architecture-view.png)

```mermaid
flowchart LR
  A["GitHub Actions"] --> B["bootstrap"]
  A --> C["terraform/environments/dev"]
  A --> D["terraform/environments/prod"]
  B --> E["Terraform state / backend"]
  C --> E
  D --> E
  C --> F["Cloud resources"]
  D --> F
  G["terraform/addons-bootstrap"] --> F
  H["terraform/addons"] --> F
  F --> I["Kubernetes cluster"]
  I --> J["GitOps / Argo CD / workloads"]
```

## Tech Stack

- Terraform
- Azure infrastructure components
- GitHub Actions
- Kubernetes
- Argo CD
- GitOps-friendly deployment model

## Setup Steps

1. Clone the repository.
2. Inspect the `bootstrap`, `terraform`, and add-on layers.
3. Initialize the environment you want to review.
4. Run `terraform plan` before any apply.
5. Keep environment values in the matching folder.

## How To Deploy Dev And Prod

### Dev

- Use the Dev workflow and Dev environment folder.
- Review the plan output.
- Apply only after the change is understood.

### Prod

- Use the Prod workflow and Prod environment folder.
- Treat the plan as change-controlled work.
- Require review and approval before apply.

## CI/CD Explanation

This repository uses workflows to keep infrastructure changes predictable.

- Plan workflows validate the delta
- Apply workflows make the infrastructure change
- Add-on workflows install supporting services
- Bootstrap workflows prepare the platform foundation

## Monitoring Explanation

The infrastructure layer does not own dashboards directly, but it supports the platform
that runs monitoring.

From a DevOps perspective, the repo should document:

- What must exist before monitoring can be deployed
- Which environment dependencies monitoring relies on
- What infrastructure needs to stay healthy for observability to work

## Security Considerations

- Do not commit secrets or credential values
- Use workflow secrets or a secret manager
- Keep backend examples generic
- Treat production plans and applies as sensitive operations
- Prefer OIDC and managed identity patterns where available

## Disaster Recovery Notes

- Rebuild infrastructure from Terraform if the environment is lost
- Reapply the matching environment stack
- Restore backend state from the documented backend if needed
- Keep add-ons and bootstrap layers in the recovery order
- Roll back by reverting the Terraform commit and re-running the plan/apply path

## Repository Scope

This repository is the source of truth for:

- Bootstrap infrastructure
- Environment-specific Terraform
- Add-ons and add-on bootstrap
- Infrastructure release workflow
