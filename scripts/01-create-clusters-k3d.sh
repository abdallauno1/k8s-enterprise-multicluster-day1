#!/usr/bin/env bash
set -euo pipefail

# Creates 3 local k3d clusters:
# - mgmt (Argo CD lives here)
# - work-eu
# - work-us
#
# Requirements: k3d, docker, kubectl

K3D=${K3D:-k3d}
echo "[+] Creating clusters..."

$K3D cluster create mgmt --agents 2 --servers 1 --wait
$K3D cluster create work-eu --agents 2 --servers 1 --wait
$K3D cluster create work-us --agents 2 --servers 1 --wait

echo "[+] Done. List clusters:"
$K3D cluster list

echo ""
echo "Next:"
echo "  bash scripts/02-install-argocd.sh"

