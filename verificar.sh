#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export KUBECONFIG="$PWD/.kubeconfig"
[[ $(kubectl config current-context) == kind-argocd-lab ]]
kubectl get nodes
kubectl wait nodes --all --for=condition=Ready --timeout=30s
kubectl -n argocd get pods
kubectl -n argocd wait application/visitas --for=jsonpath='{.status.sync.status}'=Synced --timeout=90s
kubectl -n argocd wait application/visitas --for=jsonpath='{.status.health.status}'=Healthy --timeout=90s
kubectl -n aula get deployment,service
kubectl -n argocd get application visitas
