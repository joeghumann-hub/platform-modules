# Self-Service Delivery Platform

The plan for a small self-service delivery platform: ask for a service, get it
built and deployed the same safe way every time.

## Repository boundary

- **This repository (public):** reusable Terraform modules, Ansible roles, and
  the documentation needed to use them.
- **A separate private repository:** environment definitions, real values and
  deployment workflows. It pins released versions of this one.

Credentials, Terraform state and real addresses never belong here.

## First golden path

The first release will support one small containerized service:

```text
Service request
    ↓
Standard service template
    ↓
GitHub Actions validation
    ↓
Terraform plan and apply
    ↓
Proxmox deployment
    ↓
Deployment status and runbook
```

The initial target is Proxmox VE. Terraform provides the infrastructure
interface and GitHub Actions provides the delivery control plane.

## Delivery phases

1. **Proxmox golden path** — create, validate, provision, and document one
   standard service.
2. **Azure extension** — add Azure as a second target behind the same
   provider-neutral service contract.
3. **Kubernetes extension** — add Kubernetes only after the request, promotion,
   state, and operational interfaces are stable.

The first release deliberately excludes multi-tenancy, chargeback, advanced
policy enforcement, and a full developer portal. A small complete path is more
valuable than several partially implemented targets.

## Success criteria

The platform is ready for its first demonstration when a developer can:

1. Request a service using the documented flow.
2. Receive a repository generated from the standard template.
3. Review automated validation and Terraform changes.
4. Deploy the service to the Proxmox lab environment.
5. Find the service owner, environment, deployment identifier, and rollback
   guidance.

