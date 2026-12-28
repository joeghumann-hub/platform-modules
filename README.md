# platform-modules

Reusable Terraform modules and Ansible roles for a Proxmox-based platform.

**Status: just started.** There are no modules yet. The first two planned are `proxmox-lxc` and `proxmox-vm`.

## How it is used

```
platform-modules (public)              private environments repo
  terraform modules  ── tag vX.Y.Z ──►   pins ?ref=vX.Y.Z
  ansible roles      ── tag vX.Y.Z ──►   pins the same version
```

This repo holds the reusable parts. Real addresses, credentials and state live in a private repo that pins a released version.

## Layout

- `terraform/modules/<name>/`: one folder per module (planned).
- `ansible/`: the Ansible collection (planned).
- [docs/self-service-platform.md](docs/self-service-platform.md): where this is heading.
- [docs/release-and-promotion.md](docs/release-and-promotion.md): how a release moves between environments.

## Checks

Every pull request runs a Terraform format check and a secret scan of the full Git history.

## Security

Please report problems privately: see [SECURITY.md](SECURITY.md).
