# platform-modules

Joe's public, reusable building blocks for a Proxmox-based platform: Terraform modules, Ansible roles and the GitHub Actions pipelines that check them. The private `homelab-live` repo pins released versions.

**This is a portfolio repo.** A few clean, documented and tested modules are worth more than many half-finished ones.

## How we work

- **Joe writes the code; Claude advises, plans, explains and reviews.** Explain the design and its trade-offs before any code. Write code when Joe is stuck or asks, then explain it.
- **Plan before building.** Each module starts as an issue that says what it's for, its inputs and outputs, and what is left out.
- **One thing at a time.** Finish a module before starting the next.

## Order of work

1. A Proxmox VM, first as plain Terraform.
2. GitHub Actions that check it. Explain how GitLab CI would do the same.
3. An Ansible role that sets up the VM after it exists.
4. Turn the Terraform into a reusable module, and release it.

## Done means

A module is done when all four are true:

- [ ] The pipeline checks pass.
- [ ] Its README has a working example that someone else could use.
- [ ] It created a real VM on Proxmox, and removed it again cleanly.
- [ ] Joe can explain every line.

## This repo is public

- Never commit real IPs, hostnames, domains, usernames, VM IDs, state, plan files or secrets. Use example values such as `192.0.2.10` and `example.com`.
- Anything pushed counts as published for good. If a secret is pushed, replace it; deleting the line is not enough.
- Self-hosted runners must never serve this repo. Pipelines here only check code. Anything that touches real servers runs from `homelab-live`.

## Conventions

- One module per folder in `terraform/modules/`, with `main.tf`, `variables.tf`, `outputs.tf`, `versions.tf` and a README.
- Every variable has a type and a description, and every output has a description.
- One version for the whole repo: `vX.Y.Z` tags. A published tag is never moved or reused.
- Every GitHub Action is pinned to a full commit SHA, with the version in a comment. The repo settings enforce this.
- A new pipeline check must be seen failing on bad input before it is trusted.

## Git

- Work on a branch and open a PR. Claude uses `claude/<topic>`. Joe reviews and merges.
- Conventional commits in lower case: `feat:`, `fix:`, `docs:`, `chore:`.
