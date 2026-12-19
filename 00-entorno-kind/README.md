# 🧰 Módulo 00 · Entorno de Laboratorio en Kind

> 🏠 [Inicio](../README.md) · [Siguiente: Módulo 01: Argo CD](../01-argo-cd/README.md) ➡️

> 🎯 **Objetivo:** Dejar listo tu clúster **Kind** (`argocd-lab`) con **Argo CD** y aprender a instalar de forma opcional los otros tres proyectos del ecosistema Argo (**Workflows**, **Rollouts** y **Events**) para ejecutar todos los laboratorios de la certificación **CNCF CAPA**.

---

## 📋 Prerrequisitos

- **Docker** activo (Docker Desktop, OrbStack o Docker Engine)
- **Bash**, **curl**, **shasum**
- **Kind** (`kind`)
- **kubectl** (`kubectl`)
- **Helm** (`helm`, requerido por el verificador de `setup-lab.sh`)

---

## ⚡ Paso 1: Crear el clúster Kind + Argo CD (`v3.6.7`)

Desde la raíz del repositorio ejecuta:

```bash
bash preparar.sh
export KUBECONFIG="$PWD/.kubeconfig"
kubectl config current-context
kubectl get nodes
kubectl -n argocd get pods
```

> [!TIP]
> El script [`preparar.sh`](../preparar.sh) descarga y verifica por SHA-256 el instalador [`setup-lab.sh`](https://github.com/edwinbermudez91/Fundamentos-Kubernetes/blob/main/semana-01-arquitectura/0.prepara-tu-laboratorio/setup-lab.sh) de KubeCafé, crea el clúster `argocd-lab` (1 nodo de control-plane apto para workloads) e instala **Argo CD v3.6.7** con `--server-side`.

### Acceso a la UI y CLI de Argo CD

```bash
# Obtener contraseña inicial de admin
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d; echo

# Abrir túnel hacia https://localhost:8080 (acepta el certificado autofirmado)
kubectl -n argocd port-forward svc/argocd-server 8080:443
```

---

## 🧩 Paso 2 (Opcional): Instalar los demás componentes CAPA en Kind

Cuando avances a los Módulos **02 (Workflows)**, **03 (Rollouts)** y **04 (Events)**, puedes instalarlos en el mismo clúster `argocd-lab`:

### 1. Argo Workflows (`argo` namespace)

```bash
kubectl create namespace argo --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -n argo -f https://github.com/argoproj/argo-workflows/releases/latest/download/quick-start-postgres.yaml
kubectl -n argo wait deploy/argo-server --for=condition=Available --timeout=180s
```

### 2. Argo Rollouts (`argo-rollouts` namespace)

```bash
kubectl create namespace argo-rollouts --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -n argo-rollouts -f https://github.com/argoproj/argo-rollouts/releases/latest/download/install.yaml
kubectl -n argo-rollouts wait deploy/argo-rollouts --for=condition=Available --timeout=180s
```

### 3. Argo Events (`argo-events` namespace)

```bash
kubectl create namespace argo-events --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -f https://raw.githubusercontent.com/argoproj/argo-events/stable/manifests/install.yaml
kubectl apply -f https://raw.githubusercontent.com/argoproj/argo-events/stable/manifests/install-validating-webhook.yaml
```

---

## 🧹 Limpieza del entorno

Si deseas conservar el clúster, simplemente cierra la terminal. Para destruirlo por completo:

```bash
kind delete cluster --name argocd-lab --kubeconfig "$PWD/.kubeconfig"
rm -f .kubeconfig*
```

---

🏠 [Inicio](../README.md) · [Siguiente: Módulo 01: Argo CD](../01-argo-cd/README.md) ➡️
