#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export KUBECONFIG="$PWD/.kubeconfig"
clusters=$(kind get clusters)
if ! grep -qx argocd-lab <<< "$clusters"; then
  script=$(mktemp)
  trap 'rm -f "$script"' EXIT
  curl -fsSL https://raw.githubusercontent.com/edwinbermudez91/Fundamentos-Kubernetes/main/semana-01-arquitectura/0.prepara-tu-laboratorio/setup-lab.sh -o "$script"
  echo "5d7c12753a91ffc5a11199520e01ea12c4bb785ed690088c05f42afdbc482de6  $script" | shasum -a 256 -c -
  { if [[ -n "$clusters" ]]; then echo 1; fi
    printf 'argocd-lab\n0\nn\nn\nn\n'
  } | bash "$script"
fi
kind export kubeconfig --name argocd-lab
kubectl wait --for=condition=Ready nodes --all --timeout=180s
kubectl create namespace argocd --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -n argocd --server-side -f https://raw.githubusercontent.com/argoproj/argo-cd/v3.6.7/manifests/install.yaml
kubectl -n argocd rollout status deployment/argocd-server --timeout=300s
kubectl -n argocd rollout status statefulset/argocd-application-controller --timeout=300s
