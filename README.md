# eshop-infra

Infrastructure as Code for the eShop DevOps project.

## Project Overview

- [Architecture, setup, CI/CD, security, and DR](docs/project-overview.md)

## Infrastructure Design

![DevOps Architecture View](img/devops-architecture-view.png)

This diagram shows the delivery flow, infrastructure provisioning path, deployment
layer, and runtime platform that the infra repository supports.

## Repository Purpose

This repository holds the infrastructure definitions used by the DevOps project.
It is organized by Terraform layer and by environment so changes can be reviewed,
planned, and applied in a controlled way.

## Folder Guide

- `bootstrap` - the smallest foundation needed before other Terraform stacks can run
- `terraform` - shared Terraform configuration and reusable stack layers
- `terraform/environments/dev` - the working development infrastructure stack
- `terraform/environments/prod` - the production infrastructure stack
- `terraform/addons` - cluster add-ons and platform services
- `terraform/addons-bootstrap` - bootstrap resources needed to install add-ons

## Documentation Standard

Each major folder contains a local `README.md` that explains:

- What the folder manages
- How it fits into the overall platform
- Which environment it belongs to
- What to watch for operationally

## How The Infra Is Used

The normal workflow is:

1. Review a Terraform change in the matching environment folder.
2. Run a plan first to see the exact delta.
3. Apply the change only after the plan is understood and approved.
4. Let GitOps reconcile Kubernetes resources when infra changes affect the cluster.

Bootstrap and add-ons are separated so the platform can be brought up in stages:

- Bootstrap comes first
- Add-ons come next
- Environment stacks come after that

## Safety Notes

- Do not place secret values in documentation
- Use workflow secrets or a secrets manager for sensitive material
- Review plan output before applying production changes
- Keep backend configuration examples generic and non-sensitive
