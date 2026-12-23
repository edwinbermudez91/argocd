#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

for cmd in curl kind kubectl; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "Error: falta la herramienta requerida '$cmd'. Consulta 00-entorno-kind/README.md." >&2
    exit 1
  fi
done

verify_sha256() {
  local expected="$1"
  local file="$2"
  if command -v sha256sum >/dev/null 2>&1; then
    echo "${expected}  ${file}" | sha256sum -c -
  elif command -v shasum >/dev/null 2>&1; then
    echo "${expected}  ${file}" | shasum -a 256 -c -
  else
    echo "Error: no se encontró 'sha256sum' ni 'shasum' para verificar el hash." >&2
    exit 1
  fi
}

export KUBECONFIG="$PWD/.kubeconfig"
clusters=$(kind get clusters)
if ! grep -qx argocd-lab <<< "$clusters"; then
  script=$(mktemp)
  trap 'rm -f "$script"' EXIT
  curl -fsSL https://raw.githubusercontent.com/edwinbermudez91/Fundamentos-Kubernetes/2ed4a5a266a79a2d47b94b617483df4fec71e8f4/semana-01-arquitectura/0.prepara-tu-laboratorio/setup-lab.sh -o "$script"
  verify_sha256 "5d7c12753a91ffc5a11199520e01ea12c4bb785ed690088c05f42afdbc482de6" "$script"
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
