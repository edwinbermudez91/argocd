#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if ! command -v kind >/dev/null 2>&1; then
  echo "Error: falta 'kind' en PATH." >&2
  exit 1
fi

kind delete cluster --name argocd-lab --kubeconfig "$PWD/.kubeconfig"
rm -f .kubeconfig*
echo "Clúster 'argocd-lab' y archivos .kubeconfig* eliminados."
