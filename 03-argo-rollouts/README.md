# 🚀 Módulo 03 · Argo Rollouts: Despliegues Progresivos (18% CAPA)

> 🎯 **Peso en el examen CNCF CAPA:** **18%** · Aprende por qué un `Deployment` estándar no ofrece control granular de tráfico ni promoción basada en métricas, y domina **Canary**, **Blue-Green**, **`AnalysisTemplate`** y **Traffic Management**.

---

## 1. Fundamentos Teóricos (Lo que evalúa CAPA)

### `Deployment` vs `Rollout`

| Característica | `Deployment` nativo K8s | `Rollout` (Argo Rollouts) |
| :--- | :--- | :--- |
| **Estrategias** | `RollingUpdate`, `Recreate` | **Canary** y **Blue-Green** |
| **Pausas / Promoción** | No soporta pausas controladas | `pause: {duration: 30s}` o pausa manual (`promote`) |
| **Control fino de tráfico** | Solo por proporción de réplicas | Integración con **Gateway API, NGINX, Istio, Traefik, Cilium** |
| **Rollback automático** | Solo si fallan Probes | Basado en métricas reales (`AnalysisTemplate` / Prometheus / Web) |

### Flujo de Estrategias (Canary vs Blue-Green)

![Canary avanza del 25 al 50 y al 100 por ciento. En blue-green se valida previewService y se promueve la versión a activeService.](../recursos/diagramas/rollouts.svg)

<details>
<summary>Ver diagrama en Mermaid</summary>

```mermaid
flowchart TD
    subgraph Canary
        A["25 %"] -->|Pausa de 30 s| B["50 %"]:::foco
        B -->|Promoción manual| C["100 %"]
    end
    subgraph BlueGreen["Blue-green"]
        D["activeService · estable"] --> F["Promoción manual"]:::foco
        E["previewService · candidata"] -->|Validar| F
        F --> G["activeService · nueva versión"]
    end
    classDef default fill:#E4F0FA,stroke:#14609A,color:#102949
    classDef foco fill:#FFE4D0,stroke:#BC420D,color:#762704
```

</details>

### Puntos Clave de Examen
- **Canary sin Traffic Router vs con Traffic Router:**
  - **Sin enrutador de tráfico** (solo `Service` de Kubernetes), `setWeight: 25` ajusta la proporción de Pods (ej. 1 de 4 réplicas), lo cual solo **aproxima** el porcentaje según el número de réplicas.
  - **Con Traffic Router** (Istio, NGINX Ingress, Gateway API, etc.), el peso de tráfico es exacto sin necesidad de escalar muchas réplicas.
- **Blue-Green:**
  - Requiere `activeService` (producción) y opcionalmente `previewService` (para probar la nueva versión antes de cambiar el selector de producción).
  - `autoPromotionEnabled: false` obliga a aprobar manualmente (`kubectl argo rollouts promote`) o mediante `prePromotionAnalysis`.
- **Análisis de Métricas:**
  - **`AnalysisTemplate`** (o `ClusterAnalysisTemplate`): Define *qué* medir (Prometheus, Datadog, Web, Job) y los criterios `successCondition` / `failureLimit`.
  - **`AnalysisRun`**: Es la instancia ejecutada durante un Rollout (análogo a `Job` vs `CronJob` o `Pod` vs `Deployment`).
- **Comandos clave de `kubectl argo rollouts`:**
  - `get rollout <nombre> --watch`
  - `set image <nombre> <cont>=<imagen:tag>`
  - `promote <nombre>` / `abort <nombre>` / `undo <nombre>`

---

## 2. Laboratorios Prácticos

> [!NOTE]
> Asegúrate de haber instalado Argo Rollouts en el namespace `argo-rollouts` siguiendo el [Módulo 00](../00-entorno-kind/README.md#2-argo-rollouts-argo-rollouts-namespace).

### 🧪 Lab 3.1 · Despliegue Canary con Pausas
Archivo: [`labs/01-rollout-canary.yaml`](./labs/01-rollout-canary.yaml)

```bash
kubectl create namespace aula --dry-run=client -o yaml | kubectl apply -f -
kubectl apply -f 03-argo-rollouts/labs/01-rollout-canary.yaml

# Disparar una nueva versión para observar los pasos Canary (25% -> pausa 30s -> 50% -> pausa manual)
kubectl -n aula patch rollout kubecafe-canary --type merge -p '{"spec":{"template":{"spec":{"containers":[{"name":"web","image":"argoproj/rollouts-demo:green"}]}}}}'
kubectl -n aula get rollout kubecafe-canary -w
```

### 🧪 Lab 3.2 · Despliegue Blue-Green (`activeService` y `previewService`)
Archivo: [`labs/02-rollout-bluegreen.yaml`](./labs/02-rollout-bluegreen.yaml)

```bash
kubectl apply -f 03-argo-rollouts/labs/02-rollout-bluegreen.yaml
kubectl -n aula get rollout,svc
```

### 🧪 Lab 3.3 · `AnalysisTemplate` para Verificación Automática
Archivo: [`labs/03-analysis-template.yaml`](./labs/03-analysis-template.yaml)

```bash
kubectl apply -f 03-argo-rollouts/labs/03-analysis-template.yaml
kubectl -n aula get analysistemplate
```

---

⬅️ [Módulo 02: Argo Workflows (36% CAPA)](../02-argo-workflows/README.md) · ➡️ [Módulo 04: Argo Events (12% CAPA)](../04-argo-events/README.md)
