# Zero-Trust Networking

## Pattern
- Apply a **default-deny** NetworkPolicy per namespace.
- Allow:
  - ingress controller → app service ports
  - app → required dependencies (DB, cache) only
  - DNS egress (kube-dns)

## Files
- `platform/policies/networkpolicies/` (placeholder)
- Add per-namespace policies in `apps/team-a/networkpolicies/` etc.

## Validation
- Attempt cross-namespace curl → must fail.
- Allow only required ports and destinations.
