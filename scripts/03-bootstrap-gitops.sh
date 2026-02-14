#!/usr/bin/env bash
set -euo pipefail

# Bootstrap GitOps applications (placeholders)
# This script is intentionally minimal: the repo uses GitOps, so you typically create Argo CD Applications
# pointing to platform/ and clusters/ paths.

CTX=${CTX:-k3d-mgmt}
kubectl config use-context "$CTX"

echo "[+] Placeholder: create Argo CD Applications here."
echo "Recommended: apply app-of-apps manifest stored under platform/argocd/"
echo ""
echo "Example (after you create it):"
echo "  kubectl apply -n argocd -f platform/argocd/app-of-apps.yaml"

