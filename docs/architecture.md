# Architecture Notes

## Cluster topology
- **mgmt**: Argo CD + platform tooling (optional: observability stack centralized)
- **work-eu** / **work-us**: isolated workload clusters (apps + team namespaces)

## GitOps strategy
- Argo CD runs on **mgmt** and targets all clusters.
- Separate apps for:
  - platform baseline (ingress, cert-manager, policies)
  - observability
  - DR (Velero)
  - team workloads

## DR assumptions (example)
- RPO: 1h (Velero scheduled backups hourly)
- RTO: 2–4h (depends on cluster rebuild automation)
- “Day-2+” upgrade: store IaC for cluster creation and restore workloads from Git.

## Failure simulations
1) Delete namespace `team-a` → restore from Velero
2) Delete a deployment → Argo CD reconciles automatically
3) “Cluster loss” scenario: recreate cluster → reinstall agents → restore apps
