#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export KUBECONFIG="$PWD/.kubeconfig"
kubectl create namespace aula --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -f proyecto.yaml -f aplicacion.yaml
kubectl -n argocd patch application visitas --type merge -p '{"operation":{"sync":{"prune":false}}}'
kubectl -n argocd wait application/visitas --for=jsonpath='{.status.sync.status}'=Synced --timeout=150s
kubectl -n aula rollout status deployment/guestbook-ui --timeout=150s
kubectl -n argocd get application visitas
