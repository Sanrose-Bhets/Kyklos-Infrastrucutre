# CI/CD pipelines

Template pipelines for GitHub Actions live in this folder. The **active** copies live in `.github/workflows/` — GitHub only executes workflows from that path.

## Why two locations?

- **`CI/`** — documented, versioned templates you can review, copy, and adapt without touching live workflows.
- **`.github/workflows/`** — what GitHub actually runs on push/PR. Copy a template here (and keep them in sync) to activate it.

> Status: all pipeline files are currently **empty placeholders**. Fill in `CI/` first, then copy to `.github/workflows/` to go live.

## Template map

| Template     | Purpose | Target workflow |
| ------------ | ------- | --------------- |
| `deploy.yml` | On main after release: apply `k8/` manifests to the EKS cluster | `.github/workflows/deploy.yml` |

App pipelines (`ci.yml`, `release.yml`, `security-scan.yml`) live in the **App** repository.

## Secrets required (repository settings)


Local/CI conventions:

- Same commands as the Makefile (`make tf-init`, `make tf-plan`, `make k8-apply`) so local and CI behaviour match.
- Never echo secrets; images are signed/tagged by git SHA.
