# Kyklos — Infrastructure as Code

**Infrastructure code for Kyklos**, a TLS lifecycle management service — AWS provisioning, Kubernetes manifests, server configuration, and deploy pipelines.

> **Status:** scaffold stage — repository structure and documentation only; infrastructure code not yet implemented.

This repository contains Terraform, Ansible, Kubernetes manifests, and the deploy CI pipeline. Application code lives in the sibling **App** repository.

## Tech stack

| Layer        | Technology           |
| ------------ | -------------------- |
| IaC          | Terraform (AWS)      |
| Config mgmt  | Ansible              |
| Orchestration| Kubernetes           |
| CI/CD        | GitHub Actions (templates in `CI/`) |

## Repository structure

```
Infra/
├── terraform/         AWS infrastructure (VPC, EKS, ECR, RDS, ALB)
├── ansible/           Server provisioning & agent deployment playbooks
├── k8/                Kubernetes manifests (incl. agent DaemonSet)
├── CI/                CI pipeline templates (see CI/README.md)
├── .github/           Active GitHub Actions workflows + PR template
├── docs/              Infrastructure architecture, runbook
└── Makefile           Single entry point for common tasks (make help)
```

## Quick start (once implemented)

```bash
# infrastructure
make tf-init && make tf-plan && make tf-apply

# apply Kubernetes manifests
make k8-apply

# run Ansible provisioning
make ansible-play
```

## Documentation

- [Infrastructure architecture](docs/architecture.md) — AWS topology, environments
- [Runbook](docs/runbook.md) — operational procedures
- [CI/CD pipelines](CI/README.md) — templates and how to activate them

## License

MIT — see [LICENSE](LICENSE).
