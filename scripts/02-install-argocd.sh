#!/usr/bin/env bash
set -euo pipefail

# Installs Argo CD on the mgmt cluster.
# Requirements: kubectl, helm

CTX=${CTX:-k3d-mgmt}
kubectl config use-context "$CTX"

echo "[+] Installing Argo CD..."
kubectl create namespace argocd --dry-run=client -o yaml | kubectl apply -f -

helm repo add argo https://argoproj.github.io/argo-helm
helm repo update

helm upgrade --install argocd argo/argo-cd \
  --namespace argocd \
  --set configs.params."server\.insecure"=true

echo "[+] Argo CD installed."
echo "Tip: port-forward (local demo):"
echo "  kubectl -n argocd port-forward svc/argocd-server 8080:80"

