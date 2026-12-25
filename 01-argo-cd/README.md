<a id="-módulo-01--argo-cd-gitops-y-entrega-continua-34-capa"></a>

# <img src="../recursos/titulos/mod-01.svg" width="100%" alt="🔄 Módulo 01 · Argo CD: GitOps y Entrega Continua (34% CAPA)" />

> [← 00 · Entorno Kind](../00-entorno-kind/README.md) · [Inicio](../README.md) · [Índice del curso](../README.md#indice) · [02 · Workflows →](../02-argo-workflows/README.md)

> 🎯 **Peso en el examen CNCF CAPA:** **34%** · Aprende los principios GitOps, la arquitectura interna de Argo CD, la diferencia entre *Sync* y *Health*, control de acceso con `AppProject`, `ApplicationSet`, *Sync Waves* y *Resource Hooks*, además de los laboratorios prácticos en Kind.

<a name="indice-modulo"></a>

**En este módulo**

[Fundamentos](#teoria) · [Laboratorios y requisitos](#laboratorios)

- [1.1 · Despliegue desde Git con AppProject](#lab-1-1)
- [1.2 · OutOfSync, selfHeal y prune](#lab-1-2)
- [1.3 · ComparisonError e InvalidSpecError](#lab-1-3)
- [1.4 · ApplicationSet para varios entornos](#lab-1-4)
- [1.5 · Sync Waves y hooks PreSync y PostSync](#lab-1-5)

---

<a name="teoria"></a>

<a id="1-fundamentos-teóricos-lo-que-evalúa-capa"></a>

## <img src="../recursos/titulos/mod-01-seccion-1.svg" width="100%" alt="1. Fundamentos Teóricos (Lo que evalúa CAPA)" />

<a id="los-4-principios-gitops-opengitops"></a>

### <img src="../recursos/titulos/mod-01-tema-1.svg" width="100%" alt="Los 4 Principios GitOps (OpenGitOps)" />
1. **Declarativo:** El estado deseado del sistema se describe de forma declarativa (manifiestos YAML, Helm, Kustomize).
2. **Versionado e Inmutable:** El estado deseado se almacena en Git con historial auditable y posibilidad de `rollback`.
3. **Aplicado Automáticamente (*Pulled*):** Agentes dentro del clúster (como Argo CD) obtienen el estado desde Git en lugar de depender de scripts externos con `kubectl apply` (*Push*).
4. **Reconciliado Continuamente:** El controlador compara el estado en Git contra el estado vivo en Kubernetes y corrige o reporta desviaciones (*drift*).

<a id="arquitectura-interna-de-argo-cd"></a>

### <img src="../recursos/titulos/mod-01-tema-2.svg" width="100%" alt="Arquitectura Interna de Argo CD" />

![El controlador compara manifiestos de Git con el estado de Kubernetes. El servidor y ApplicationSet gestionan recursos mediante la API.](../recursos/diagramas/argo-cd.svg)

<details>
<summary>Ver diagrama en Mermaid</summary>

```mermaid
flowchart TD
    G["Git"] --> R["argocd-repo-server"]
    R -->|Manifiestos| C["argocd-application-controller"]:::foco
    C <-->|Observa y sincroniza| K["API de Kubernetes"]
    U["CLI o interfaz web"] --> S["argocd-server"]
    S <--> K
    A["Controlador de ApplicationSet"] -->|Crea Applications| K
    classDef default fill:#E4F0FA,stroke:#14609A,color:#102949
    classDef foco fill:#FFE4D0,stroke:#BC420D,color:#762704
```

</details>

| Componente | Responsabilidad clave |
| :--- | :--- |
| **`argocd-server`** | Expone la API REST/gRPC, la interfaz web, autenticación SSO/OIDC y autorización RBAC. |
| **`argocd-repo-server`** | Mantiene caché local de los repositorios Git y renderiza manifiestos (YAML plano, Helm, Kustomize, Jsonnet). Si falla una ruta o plantilla, dispara `ComparisonError`. |
| **`argocd-application-controller`** | Bucle de reconciliación: compara el estado deseado vs. el estado vivo en Kubernetes, evalúa *Sync* y *Health*, y ejecuta los syncs (`selfHeal`, `prune`). |
| **`argocd-applicationset-controller`** | Genera automáticamente múltiples recursos `Application` a partir de generadores (`List`, `Git`, `Cluster`, `Matrix`, `Merge`). |

<a id="conceptos-clave-para-el-examen"></a>

### <img src="../recursos/titulos/mod-01-tema-3.svg" width="100%" alt="Conceptos Clave para el Examen" />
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

[↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Laboratorios →](#laboratorios)

---

<a name="laboratorios"></a>

<a id="2-laboratorios-prácticos-paso-a-paso"></a>

## <img src="../recursos/titulos/mod-01-seccion-2.svg" width="100%" alt="2. Laboratorios Prácticos Paso a Paso" />

> [!IMPORTANT]
> Todos los comandos de este módulo se ejecutan desde la **raíz del repositorio** con el clúster activo:
> ```bash
> bash preparar.sh
> export KUBECONFIG="$PWD/.kubeconfig"
> kubectl config current-context   # Salida esperada: kind-argocd-lab
> ```

[↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Lab 1.1 →](#lab-1-1)

---

<a name="lab-1-1"></a>

<a id="-lab-11--despliegue-declarativo-desde-git-y-gobernanza-con-appproject"></a>

### <img src="../recursos/titulos/lab-1-1.svg" width="100%" alt="🧪 Lab 1.1 · Despliegue Declarativo desde Git y Gobernanza con AppProject" />

**Objetivo:** Comprender cómo `AppProject` delimita qué puede desplegar una `Application` y verificar la primera sincronización desde Git.

1. **Paso 1 — Inspecciona las restricciones de seguridad en [`proyecto.yaml`](../proyecto.yaml):**
   - `sourceRepos`: solo permite `https://github.com/argoproj/argocd-example-apps.git`.
   - `destinations`: solo permite el namespace `aula` en el clúster local (`https://kubernetes.default.svc`).
   - `namespaceResourceWhitelist`: solo permite crear `Deployment` y `Service`.
2. **Paso 2 — Crea el namespace `aula`, aplica el proyecto/aplicación y lanza la sincronización:**
   ```bash
   bash sincronizar.sh
   ```
   **Salida esperada:** la aplicación `visitas` aparece con `SYNC STATUS: Synced` y `HEALTH STATUS: Healthy`.
3. **Paso 3 — Verifica los recursos creados en Kubernetes y el commit sincronizado:**
   ```bash
   kubectl -n aula get deploy,svc,pods
   kubectl -n argocd get application visitas -o jsonpath='{.status.sync.revision}'; echo
   ```
   **Salida esperada:** 1 réplica `Running` de `guestbook-ui` y el SHA `8088f4c0d970abb09e250248cc97e35623447cb5`.

[↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Lab 1.2 →](#lab-1-2)

---

<a name="lab-1-2"></a>

<a id="-lab-12--drift-detection-outofsync-selfheal-y-prune"></a>

### <img src="../recursos/titulos/lab-1-2.svg" width="100%" alt="🧪 Lab 1.2 · Drift Detection (OutOfSync), selfHeal y prune" />

**Objetivo:** Observar la diferencia entre *Health* y *Sync* cuando alguien modifica el clúster manualmente sin pasar por Git.

1. **Paso 1 — Escala manualmente el Deployment fuera de Git:**
   ```bash
   kubectl -n aula scale deploy/guestbook-ui --replicas=2
   kubectl -n argocd wait application/visitas --for=jsonpath='{.status.sync.status}'=OutOfSync --timeout=90s
   kubectl -n argocd get application visitas
   ```
   **Salida esperada:** `SYNC STATUS: OutOfSync` y `HEALTH STATUS: Healthy` (los 2 Pods están sanos, pero Git pide 1 réplica).
2. **Paso 2 — Activa la autocorrección (`selfHeal: true`) sin borrado automático (`prune: false`):**
   ```bash
   kubectl -n argocd patch application visitas --type merge -p '{"spec":{"syncPolicy":{"automated":{"selfHeal":true,"prune":false}}}}'
   kubectl -n aula wait deploy/guestbook-ui --for=jsonpath='{.spec.replicas}'=1 --timeout=90s
   ```
   **Salida esperada:** Argo CD detecta el *drift* y devuelve `guestbook-ui` a `1` réplica automáticamente.
3. **Paso 3 — Repite la prueba con `selfHeal` activo y luego apaga `syncPolicy`:**
   ```bash
   kubectl -n aula scale deploy/guestbook-ui --replicas=3
   kubectl -n aula wait deploy/guestbook-ui --for=jsonpath='{.spec.replicas}'=1 --timeout=90s
   kubectl -n argocd patch application visitas --type merge -p '{"spec":{"syncPolicy":null}}'
   ```

[← Lab 1.1](#lab-1-1) · [↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Lab 1.3 →](#lab-1-3)

---

<a name="lab-1-3"></a>

<a id="-lab-13--diagnóstico-de-fallos-comparisonerror-e-invalidspecerror"></a>

### <img src="../recursos/titulos/lab-1-3.svg" width="100%" alt="🧪 Lab 1.3 · Diagnóstico de Fallos (ComparisonError e InvalidSpecError)" />

**Objetivo:** Identificar exactamente qué componente falla ante un error de Git vs. un error de gobernanza en `AppProject`.

1. **Paso 1 — Simula una ruta inexistente en Git (`repo-server`):**
   ```bash
   kubectl -n argocd patch application visitas --type merge -p '{"spec":{"source":{"path":"no-existe"}}}'
   sleep 5
   kubectl -n argocd describe application visitas | grep -A 6 "Conditions:"
   ```
   **Salida esperada:** condición `ComparisonError` indicando que `no-existe` no existe en el repositorio. Observa que `kubectl -n aula get pods` sigue corriendo la versión anterior sana.
2. **Paso 2 — Restaura la aplicación y prueba un namespace prohibido por `AppProject`:**
   ```bash
   kubectl apply -f aplicacion.yaml
   kubectl -n argocd patch application visitas --type merge -p '{"spec":{"destination":{"namespace":"fuera-del-curso"}}}'
   sleep 5
   kubectl -n argocd describe application visitas | grep -A 6 "Conditions:"
   ```
   **Salida esperada:** condición `InvalidSpecError` porque `fuera-del-curso` no está permitido en `proyecto.yaml`.
3. **Paso 3 — Restaura el estado original y valida:**
   ```bash
   kubectl apply -f aplicacion.yaml
   bash verificar.sh
   ```

[← Lab 1.2](#lab-1-2) · [↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Lab 1.4 →](#lab-1-4)

---

<a name="lab-1-4"></a>

<a id="-lab-14--applicationset-list-generator-multi-entorno"></a>

### <img src="../recursos/titulos/lab-1-4.svg" width="100%" alt="🧪 Lab 1.4 · ApplicationSet (List Generator) Multi-Entorno" />

**Objetivo:** Generar automáticamente múltiples `Application` (`guestbook-dev` y `guestbook-staging`) desde una única plantilla.

1. **Paso 1 — Revisa [`labs/01-applicationset-list.yaml`](./labs/01-applicationset-list.yaml) y aplícalo:**
   ```bash
   kubectl apply -f 01-argo-cd/labs/01-applicationset-list.yaml
   ```
2. **Paso 2 — Comprueba que el `ApplicationSet Controller` creó dos `Application`:**
   ```bash
   kubectl -n argocd get applicationset,application
   ```
   **Salida esperada:** aparecen `guestbook-dev` (destino `aula-dev`) y `guestbook-staging` (destino `aula-staging`).
3. **Paso 3 — Limpieza del Lab 1.4:**
   ```bash
   kubectl delete -f 01-argo-cd/labs/01-applicationset-list.yaml
   ```

[← Lab 1.3](#lab-1-3) · [↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Lab 1.5 →](#lab-1-5)

---

<a name="lab-1-5"></a>

<a id="-lab-15--sync-waves--1-0-1-y-resource-hooks-presync--postsync"></a>

### <img src="../recursos/titulos/lab-1-5.svg" width="100%" alt="🧪 Lab 1.5 · Sync Waves (-1, 0, 1) y Resource Hooks (PreSync / PostSync)" />

**Objetivo:** Controlar el orden exacto de despliegue entre ConfigMap, Deployment, Service y Jobs de verificación.

1. **Paso 1 — Inspecciona [`labs/02-presync-hook-job.yaml`](./labs/02-presync-hook-job.yaml) (`PreSync` Job) y [`labs/03-sync-waves-multi-recurso.yaml`](./labs/03-sync-waves-multi-recurso.yaml):**
   - `ConfigMap` (`sync-wave: "-1"`) se aplica **primero**.
   - `Deployment` (`sync-wave: "0"`) se aplica **después** y espera a estar `Healthy`.
   - `Service` (`sync-wave: "1"`) se aplica **al final**.
   - `Job` (`hook: PostSync`) se ejecuta solo cuando todo alcanzó `Healthy` y se autoelimina (`HookSucceeded`).
2. **Paso 2 — Simula localmente el orden de despliegue en `aula` y observa el Job de verificación:**
   ```bash
   kubectl apply -f 01-argo-cd/labs/02-presync-hook-job.yaml
   kubectl -n aula wait --for=condition=complete job/pre-sync-db-check --timeout=60s
   kubectl -n aula logs job/pre-sync-db-check
   ```
   **Salida esperada:** `Verificando precondiciones antes del Sync en Argo CD...` seguido de `OK`.
3. **Paso 3 — Aplica los recursos con Sync Waves y valida el orden:**
   ```bash
   kubectl apply -f 01-argo-cd/labs/03-sync-waves-multi-recurso.yaml
   kubectl -n aula rollout status deploy/kubecafe-wave-app --timeout=90s
   kubectl -n aula wait --for=condition=complete job/post-sync-smoke-test --timeout=60s
   kubectl -n aula logs job/post-sync-smoke-test
   ```
4. **Paso 4 — Limpieza del Lab 1.5:**
   ```bash
   kubectl delete -f 01-argo-cd/labs/03-sync-waves-multi-recurso.yaml
   kubectl delete -f 01-argo-cd/labs/02-presync-hook-job.yaml
   ```

[← Lab 1.4](#lab-1-4) · [↑ Índice del módulo](#indice-modulo)

---

[← 00 · Entorno Kind](../00-entorno-kind/README.md) · [Inicio](../README.md) · [Índice del curso](../README.md#indice) · [02 · Workflows →](../02-argo-workflows/README.md)
