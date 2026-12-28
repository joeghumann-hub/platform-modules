# platform-modules

Public repo with Joe's reusable Terraform modules and Ansible roles. The private `homelab-live` repo pins released versions of it.

## This repo is public

- Never commit real IPs, hostnames, domains, usernames, VM IDs, state, plan files or secrets. Use example values such as `192.0.2.10` and `example.com`.
- Anything pushed must be treated as published for good. If a secret is pushed, replace it; deleting the line is not enough.
- Self-hosted runners must never serve this repo. CI uses GitHub-hosted runners only.

## How we work

- **Joe writes the modules and roles.** Explain the concept, let him try, then review it with him. Give the full solution after his attempt or when he asks. Claude can write docs, CI and small fixes.
- No Kubernetes until Joe asks for it.

## Conventions

- One module per folder in `terraform/modules/`, with `main.tf`, `variables.tf`, `outputs.tf`, `versions.tf` and a README.
- One version for the whole repo: `vX.Y.Z` tags. A published tag is never moved or reused.
- Every GitHub Action is pinned to a full commit SHA, with the version in a comment. The repo settings enforce this.

## Git

- Work on a branch and open a PR. Claude uses `claude/<topic>`. Joe reviews and merges.
- Conventional commits in lower case: `feat:`, `fix:`, `docs:`, `chore:`.
