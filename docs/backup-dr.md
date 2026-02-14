# Backup & Disaster Recovery (DR)

## Tooling
- Velero for backup/restore
- Object storage backend:
  - Local: MinIO (for demos)
  - Cloud: S3/Azure Blob/GCS

## Runbook: restore a namespace (high-level)
1. Verify last successful backup
2. Restore namespace + resources
3. Verify services/ingress
4. Validate metrics/logs and close incident

## Drill checklist
- Delete a namespace on a workload cluster
- Perform restore and record:
  - time to recover (RTO)
  - data freshness (RPO)
  - gaps or manual steps to automate next
