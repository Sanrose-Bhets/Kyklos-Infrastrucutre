# Infrastructure Architecture

## Overview

Kyklos infrastructure runs on AWS: a VPC hosts an EKS cluster running the control plane and agents, with RDS for PostgreSQL and an ALB for ingress. ECR stores application images built by the App repository's release pipeline.

## Topology (planned)

```
terraform/  →  VPC, EKS, ECR, RDS, ALB (AWS)
ansible/    →  server provisioning & agent deployment
k8/         →  Kubernetes manifests (namespace, ingress, backend, frontend, agent DaemonSet)
```

## Environments

| Environment | Purpose |
| ----------- | ------- |
| local       | Docker Compose (App repository) |
| staging     | EKS cluster applied via `make k8-apply` |
