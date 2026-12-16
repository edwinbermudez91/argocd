# 🔄 Módulo 01 · Argo CD: GitOps y Entrega Continua (34% CAPA)

> 🎯 **Peso en el examen CNCF CAPA:** **34%** · Aprende los principios GitOps, la arquitectura interna de Argo CD, la diferencia entre *Sync* y *Health*, control de acceso con `AppProject`, `ApplicationSet`, *Sync Waves* y *Resource Hooks*, además de los laboratorios prácticos en Kind.

---

## 1. Fundamentos Teóricos (Lo que evalúa CAPA)

### Los 4 Principios GitOps (OpenGitOps)
1. **Declarativo:** El estado deseado del sistema se describe de forma declarativa (manifiestos YAML, Helm, Kustomize).
2. **Versionado e Inmutable:** El estado deseado se almacena en Git con historial auditable y posibilidad de `rollback`.
3. **Aplicado Automáticamente (*Pulled*):** Agentes dentro del clúster (como Argo CD) obtienen el estado desde Git en lugar de depender de scripts externos con `kubectl apply` (*Push*).
4. **Reconciliado Continuamente:** El controlador compara el estado en Git contra el estado vivo en Kubernetes y corrige o reporta desviaciones (*drift*).

### Arquitectura Interna de Argo CD

```mermaid
flowchart LR
    GIT["📦 Repositorio Git<br/>(Estado Deseado)"] -->|Clona / Renderiza| REPO["🧩 argocd-repo-server<br/>(Helm / Kustomize / YAML)"]
    USER["👩‍💻 Dev / CLI / UI"] -->|API / gRPC| API["🌐 argocd-server<br/>(API, UI, SSO, RBAC)"]
    API -->|Lee / Escribe CRDs| K8S["☸️ Kubernetes API<br/>(Application, AppProject)"]
    REPO -->|Manifiestos| CTRL["⚙️ argocd-application-controller<br/>(Reconciliación & Sync)"]
    CTRL <-->|Compara Live vs Desired| K8S
    APPSET["🧬 ApplicationSet Controller<br/>(Generadores List/Git/Cluster)"] -->|Genera Applications| K8S

    style GIT fill:#0F172A,stroke:#EF7B4D,color:#F8FAFC
    style REPO fill:#0F172A,stroke:#38BDF8,color:#F8FAFC
    style API fill:#0F172A,stroke:#326CE5,color:#F8FAFC
    style CTRL fill:#0F172A,stroke:#10B981,color:#F8FAFC
    style APPSET fill:#0F172A,stroke:#A855F7,color:#F8FAFC
```

| Componente | Responsabilidad clave |
| :--- | :--- |
| **`argocd-server`** | Expone la API REST/gRPC, la interfaz web, autenticación SSO/OIDC y autorización RBAC. |
| **`argocd-repo-server`** | Mantiene caché local de los repositorios Git y renderiza manifiestos (YAML plano, Helm, Kustomize, Jsonnet). Si falla una ruta o plantilla, dispara `ComparisonError`. |
| **`argocd-application-controller`** | Bucle de reconciliación: compara el estado deseado vs. el estado vivo en Kubernetes, evalúa *Sync* y *Health*, y ejecuta los syncs (`selfHeal`, `prune`). |
| **`argocd-applicationset-controller`** | Genera automáticamente múltiples recursos `Application` a partir de generadores (`List`, `Git`, `Cluster`, `Matrix`, `Merge`). |

### Conceptos Clave para el Examen
- **Estado de Sincronización (*Sync Status*):**
  - `Synced`: El estado vivo coincide con el estado renderizado desde Git.
  - `OutOfSync`: Hay diferencias entre Git y el clúster (por cambio en Git o modificación manual en el clúster).
- **Estado de Salud (*Health Status*):**
  - `Healthy`, `Progressing`, `Degraded`, `Suspended`, `Missing`, `Unknown`.
  - ⚠️ **Regla de oro CAPA:** Una app puede estar **`Synced` + `Degraded`** (el YAML coincide con Git, pero el Pod falla con `ImagePullBackOff` o `CrashLoopBackOff`) o **`OutOfSync` + `Healthy`** (alguien escaló réplicas manualmente en el clúster; todo corre sano, pero no coincide con Git).
- **Políticas de Sincronización (`syncPolicy.automated`):**
  - `selfHeal: true`: Revierte cambios manuales hechos directamente con `kubectl` en el clúster.
  - `prune: true`: Elimina del clúster los recursos administrados que fueron borrados de Git.
- **`AppProject` (Gobernanza y Multi-Tenancy):**
  - Restringe qué repositorios (`sourceRepos`), qué clústeres/namespaces (`destinations`) y qué tipos de recursos (`namespaceResourceWhitelist` / `clusterResourceWhitelist`) puede desplegar una `Application`.
- **Sync Phases & Hooks (`argocd.argoproj.io/hook`):**
  - `PreSync`: Se ejecuta antes de aplicar los manifiestos principales (ej. Job de migración o validación de esquema). Si falla, detiene el Sync.
  - `Sync`: Junto con los manifiestos principales (ordenados por `argocd.argoproj.io/sync-wave`, ej. `-1`, `0`, `1`).
  - `PostSync`: Después de que los recursos alcanzan `Healthy` (ej. pruebas smoke o notificación).
  - `SyncFail`: Solo si la sincronización falla.

---

## 2. Laboratorios Prácticos Paso a Paso

> [!IMPORTANT]
> Asegúrate de tener el clúster activo y el `KUBECONFIG` exportado:
> ```bash
> bash ../preparar.sh   # o desde la raíz: bash preparar.sh
> export KUBECONFIG="$PWD/.kubeconfig"
> ```

### 🧪 Lab 1.1 · Despliegue Declarativo desde Git y Gobernanza con `AppProject`
Revisa [`proyecto.yaml`](../proyecto.yaml) (restringe `sourceRepos`, `destinations` al namespace `aula` y `namespaceResourceWhitelist` a `Deployment` y `Service`) y [`aplicacion.yaml`](../aplicacion.yaml).

```bash
# Desde la raíz del repositorio:
bash sincronizar.sh
kubectl -n aula get deploy,svc,pods
kubectl -n argocd get application visitas -o jsonpath='{.status.sync.revision}'; echo
```

### 🧪 Lab 1.2 · Drift Detection (`OutOfSync`), `selfHeal` y `prune`
Simula un cambio manual fuera de Git (escala a 2 réplicas cuando Git pide 1):

```bash
kubectl -n aula scale deploy/guestbook-ui --replicas=2
kubectl -n argocd wait application/visitas --for=jsonpath='{.status.sync.status}'=OutOfSync --timeout=90s
kubectl -n argocd get application visitas
```

Activa `selfHeal: true` y comprueba cómo Argo CD revierte el cambio manual automáticamente:

```bash
kubectl -n argocd patch application visitas --type merge -p '{"spec":{"syncPolicy":{"automated":{"selfHeal":true,"prune":false}}}}'
kubectl -n aula wait deploy/guestbook-ui --for=jsonpath='{.spec.replicas}'=1 --timeout=90s
kubectl -n argocd patch application visitas --type merge -p '{"spec":{"syncPolicy":null}}'
```

### 🧪 Lab 1.3 · Diagnóstico de Fallos (`ComparisonError` e `InvalidSpecError`)

```bash
# 1. Ruta inexistente en Git -> ComparisonError (repo-server)
kubectl -n argocd patch application visitas --type merge -p '{"spec":{"source":{"path":"no-existe"}}}'
kubectl -n argocd describe application visitas

# 2. Restaurar y probar namespace prohibido por AppProject -> InvalidSpecError
kubectl apply -f aplicacion.yaml
kubectl -n argocd patch application visitas --type merge -p '{"spec":{"destination":{"namespace":"fuera-del-curso"}}}'
kubectl -n argocd describe application visitas

# 3. Restaurar estado sano
kubectl apply -f aplicacion.yaml
bash verificar.sh
```

### 🧪 Lab 1.4 · `ApplicationSet` (List Generator) y `PreSync` Hook
Explora los manifiestos de ejemplo incluidos en este módulo:
- [`labs/01-applicationset-list.yaml`](./labs/01-applicationset-list.yaml): Genera `guestbook-dev` (`aula-dev`) y `guestbook-staging` (`aula-staging`) automáticamente desde una lista.
- [`labs/02-presync-hook-job.yaml`](./labs/02-presync-hook-job.yaml): Job anotado con `argocd.argoproj.io/hook: PreSync` y `hook-delete-policy: HookSucceeded`.

```bash
kubectl apply -f 01-argo-cd/labs/01-applicationset-list.yaml
kubectl -n argocd get applicationset,application
```

---

⬅️ [Módulo 00: Entorno Kind](../00-entorno-kind/README.md) · ➡️ [Módulo 02: Argo Workflows (36% CAPA)](../02-argo-workflows/README.md)
