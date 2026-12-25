<a id="-módulo-00--entorno-de-laboratorio-en-kind"></a>

# <img src="../recursos/titulos/mod-00.svg" width="100%" alt="🧰 Módulo 00 · Entorno de Laboratorio en Kind" />

> [Inicio](../README.md) · [Índice del curso](../README.md#indice) · [01 · Argo CD →](../01-argo-cd/README.md)

> 🎯 **Objetivo:** Dejar listo tu clúster **Kind** (`argocd-lab`) con **Argo CD** y aprender a instalar de forma opcional los otros tres proyectos del ecosistema Argo (**Workflows**, **Rollouts** y **Events**) para ejecutar todos los laboratorios de la certificación **CNCF CAPA**.

<a name="indice-modulo"></a>

**En este módulo**

[Prerrequisitos](#requisitos) · [Crear el clúster y acceder a Argo CD](#instalacion) · [Instalar componentes opcionales](#componentes) · [Limpieza](#limpieza)

---

<a name="requisitos"></a>

<a id="-prerrequisitos"></a>

## <img src="../recursos/titulos/mod-00-seccion-1.svg" width="100%" alt="📋 Prerrequisitos" />

- **Docker** activo (Docker Desktop, OrbStack o Docker Engine)
- **Bash**, **curl**, **shasum**
- **Kind** (`kind`)
- **kubectl** (`kubectl`)
- **Helm** (`helm`, requerido por el verificador de `setup-lab.sh`)

[↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Crear el clúster y acceder a Argo CD →](#instalacion)

---

<a name="instalacion"></a>

<a id="-paso-1-crear-el-clúster-kind--argo-cd-v367"></a>

## <img src="../recursos/titulos/mod-00-seccion-2.svg" width="100%" alt="⚡ Paso 1: Crear el clúster Kind + Argo CD (v3.6.7)" />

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

<a id="acceso-a-la-ui-y-cli-de-argo-cd"></a>

### <img src="../recursos/titulos/mod-00-tema-1.svg" width="100%" alt="Acceso a la UI y CLI de Argo CD" />

```bash
# Obtener contraseña inicial de admin
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d; echo

# Abrir túnel hacia https://localhost:8080 (acepta el certificado autofirmado)
kubectl -n argocd port-forward svc/argocd-server 8080:443
```

[↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Instalar componentes opcionales →](#componentes)

---

<a name="componentes"></a>

<a id="-paso-2-opcional-instalar-los-demás-componentes-capa-en-kind"></a>

## <img src="../recursos/titulos/mod-00-seccion-3.svg" width="100%" alt="🧩 Paso 2 (Opcional): Instalar los demás componentes CAPA en Kind" />

Cuando avances a los Módulos **02 (Workflows)**, **03 (Rollouts)** y **04 (Events)**, puedes instalarlos en el mismo clúster `argocd-lab`:

<a id="1-argo-workflows-argo-namespace"></a>

### <img src="../recursos/titulos/mod-00-tema-2.svg" width="100%" alt="1. Argo Workflows (argo namespace)" />

```bash
kubectl create namespace argo --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -n argo -f https://github.com/argoproj/argo-workflows/releases/latest/download/quick-start-postgres.yaml
kubectl -n argo wait deploy/argo-server --for=condition=Available --timeout=180s
```

<a id="2-argo-rollouts-argo-rollouts-namespace"></a>

### <img src="../recursos/titulos/mod-00-tema-3.svg" width="100%" alt="2. Argo Rollouts (argo-rollouts namespace)" />

```bash
kubectl create namespace argo-rollouts --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -n argo-rollouts -f https://github.com/argoproj/argo-rollouts/releases/latest/download/install.yaml
kubectl -n argo-rollouts wait deploy/argo-rollouts --for=condition=Available --timeout=180s
```

<a id="3-argo-events-argo-events-namespace"></a>

### <img src="../recursos/titulos/mod-00-tema-4.svg" width="100%" alt="3. Argo Events (argo-events namespace)" />

```bash
kubectl create namespace argo-events --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -f https://raw.githubusercontent.com/argoproj/argo-events/stable/manifests/install.yaml
kubectl apply -f https://raw.githubusercontent.com/argoproj/argo-events/stable/manifests/install-validating-webhook.yaml
```

[↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Limpieza →](#limpieza)

---

<a name="limpieza"></a>

<a id="-limpieza-del-entorno"></a>

## <img src="../recursos/titulos/mod-00-seccion-4.svg" width="100%" alt="🧹 Limpieza del entorno" />

Si deseas conservar el clúster, simplemente cierra la terminal. Para destruirlo por completo:

```bash
kind delete cluster --name argocd-lab --kubeconfig "$PWD/.kubeconfig"
rm -f .kubeconfig*
```

[↑ Índice del módulo](#indice-modulo)

---

[Inicio](../README.md) · [Índice del curso](../README.md#indice) · [01 · Argo CD →](../01-argo-cd/README.md)
