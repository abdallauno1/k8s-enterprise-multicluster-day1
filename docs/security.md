# Security + Governance

## Admission policy (Kyverno)
Enforce:
- No `:latest` image tags
- Require CPU/memory requests & limits
- Block privileged containers
- Optional: require signed images (policy wiring varies by runtime)

## RBAC
- Team-scoped roles (namespace-admin / namespace-dev)
- No cluster-admin for app teams

## Notes
Treat policy failures as signals for platform maturity: document exceptions and approval flow.
