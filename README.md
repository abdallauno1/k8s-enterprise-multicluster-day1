# Enterprise-Grade Kubernetes Multi-Cluster + Disaster Recovery Blueprint (GitOps)

**Goal:** demonstrate Kubernetes Specialist capability by designing and implementing an enterprise-style platform with:
- **Multi-cluster** (management + 2 workload clusters)
- **GitOps** (Argo CD managing all clusters)
- **Zero-trust networking** (default-deny + explicit allow)
- **Policy-as-Code** (Kyverno)
- **Service Mesh** (mTLS + traffic management)
- **Observability** (metrics + logs)
- **Backup & DR** (Velero + restore runbook)

> This repo is intentionally **platform/infra-level**. It’s a blueprint you can adapt to any cloud (EKS/AKS/GKE) or on-prem.

---

## Architecture

See: `diagrams/architecture.png`

Key ideas:
- **Mgmt cluster** hosts Argo CD and platform tooling.
- **Workload clusters** host team namespaces and apps.
- **Git** is the source of truth. Argo CD syncs platform + apps.
- **DR** uses Velero backups (scheduled) + tested restore workflow.

---

## Day plan (recommended: Day1–Day3)

### Day 1 — Foundations (cluster topology + GitOps bootstrap)
**Deliverables**
- Create **3 clusters** locally (k3d or kind): `mgmt`, `work-eu`, `work-us`
- Install Argo CD on `mgmt`
- Register workload clusters in Argo CD
- Define GitOps structure for platform + apps
- Minimal “hello service” in both workload clusters (Team A/B)

**Success criteria**
- `argocd app list` shows apps synced across clusters
- Each workload cluster has separate namespaces and sample workloads

---

### Day 2 — Enterprise controls (security + networking + mesh)
**Deliverables**
- Multi-tenancy model:
  - `team-a`, `team-b` namespaces
  - RBAC roles + least privilege
  - ResourceQuota + LimitRange
- Zero-trust networking:
  - default deny NetworkPolicies
  - explicit allow from ingress + within allowed services
- Policy-as-Code with Kyverno:
  - block `:latest`
  - require requests/limits
  - block privileged containers
- Optional but recommended: Service mesh (Istio/Linkerd)
  - enable **mTLS**
  - traffic split (canary) example

**Success criteria**
- A pod without requests/limits is rejected
- Cross-namespace traffic is blocked unless explicitly allowed
- Mesh mTLS is enabled (if using mesh)

---

### Day 3 — Observability + Disaster Recovery (the “specialist” differentiator)
**Deliverables**
- Observability:
  - kube-prometheus-stack (metrics + dashboards)
  - Loki (logs) + Grafana
- Backup & DR:
  - Velero installed on workload clusters
  - scheduled backups to a local S3 (MinIO) or file-based backend
  - restore drill (simulate failure and recover)
- Runbooks:
  - DR RTO/RPO assumptions
  - “How to restore a namespace/app”
  - Postmortem template

**Success criteria**
- Grafana shows cluster dashboards + app metrics
- You can restore a deleted namespace/app from backup

---

## Quick start (local)

### Prereqs
- Docker
- kubectl
- k3d (recommended) or kind
- Helm

### Create clusters
Run:
```bash
bash scripts/01-create-clusters-k3d.sh
```

### Install Argo CD on mgmt
```bash
bash scripts/02-install-argocd.sh
```

### Bootstrap GitOps apps
```bash
bash scripts/03-bootstrap-gitops.sh
```

> Scripts are **safe-by-default** and assume local k3d. Edit cluster names if you use kind.

---

## GitOps layout (what Argo CD syncs)

- `platform/` → shared platform components (ingress, policies, obs, mesh, DR)
- `clusters/<env>/` → environment overlays (dev/staging/prod)
- `apps/` → team workloads and example services

---

## Why this reads “senior”
This repo demonstrates:
- **Cluster topology** decisions (mgmt vs workload clusters)
- **Multi-tenancy** boundaries and governance
- **Security posture** via admission policies + network segmentation
- **Operability** (observability + runbooks)
- **Resilience** (backup & tested restore)

---

## License
MIT
