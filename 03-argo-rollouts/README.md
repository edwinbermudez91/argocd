<a id="-módulo-03--argo-rollouts-despliegues-progresivos-18-capa"></a>

# <img src="../recursos/titulos/mod-03.svg" width="100%" alt="🚀 Módulo 03 · Argo Rollouts: Despliegues Progresivos (18% CAPA)" />

> [← 02 · Workflows](../02-argo-workflows/README.md) · [Inicio](../README.md) · [Índice del curso](../README.md#indice) · [04 · Events →](../04-argo-events/README.md)

> 🎯 **Peso en el examen CNCF CAPA:** **18%** · Aprende por qué un `Deployment` estándar no ofrece control granular de tráfico ni promoción basada en métricas, y domina **Canary**, **Blue-Green**, **`AnalysisTemplate`** y **Traffic Management**.

<a name="indice-modulo"></a>

**En este módulo**

[Fundamentos](#teoria) · [Laboratorios y requisitos](#laboratorios)

- [3.1 · Canary, pausas, promoción y reversión](#lab-3-1)
- [3.2 · Blue-green y servicios de vista previa](#lab-3-2)
- [3.3 · Verificación con AnalysisTemplate](#lab-3-3)
- [3.4 · Canary con AnalysisTemplate y AnalysisRun](#lab-3-4)

---

<a name="teoria"></a>

<a id="1-fundamentos-teóricos-lo-que-evalúa-capa"></a>

## <img src="../recursos/titulos/mod-03-seccion-1.svg" width="100%" alt="1. Fundamentos Teóricos (Lo que evalúa CAPA)" />

<a id="deployment-vs-rollout"></a>

### <img src="../recursos/titulos/mod-03-tema-1.svg" width="100%" alt="Deployment vs Rollout" />

| Característica | `Deployment` nativo K8s | `Rollout` (Argo Rollouts) |
| :--- | :--- | :--- |
| **Estrategias** | `RollingUpdate`, `Recreate` | **Canary** y **Blue-Green** |
| **Pausas / Promoción** | No soporta pausas controladas | `pause: {duration: 30s}` o pausa manual (`promote`) |
| **Control fino de tráfico** | Solo por proporción de réplicas | Integración con **Gateway API, NGINX, Istio, Traefik, Cilium** |
| **Rollback automático** | Solo si fallan Probes | Basado en métricas reales (`AnalysisTemplate` / Prometheus / Web) |

<a id="flujo-de-estrategias-canary-vs-blue-green"></a>

### <img src="../recursos/titulos/mod-03-tema-2.svg" width="100%" alt="Flujo de Estrategias (Canary vs Blue-Green)" />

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

<a id="puntos-clave-de-examen"></a>

### <img src="../recursos/titulos/mod-03-tema-3.svg" width="100%" alt="Puntos Clave de Examen" />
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

[↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Laboratorios →](#laboratorios)

---

<a name="laboratorios"></a>

<a id="2-laboratorios-prácticos"></a>

## <img src="../recursos/titulos/mod-03-seccion-2.svg" width="100%" alt="2. Laboratorios Prácticos" />

> [!NOTE]
> Asegúrate de haber instalado Argo Rollouts en el namespace `argo-rollouts` siguiendo el [Módulo 00](../00-entorno-kind/README.md#2-argo-rollouts-argo-rollouts-namespace) y de tener `export KUBECONFIG="$PWD/.kubeconfig"` desde la raíz del repo.

[↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Lab 3.1 →](#lab-3-1)

---

<a name="lab-3-1"></a>

<a id="-lab-31--despliegue-canary-con-pausas-promoción-y-rollback-promote--abort"></a>

### <img src="../recursos/titulos/lab-3-1.svg" width="100%" alt="🧪 Lab 3.1 · Despliegue Canary con Pausas, Promoción y Rollback (promote / abort)" />

**Objetivo:** Desplegar una versión inicial `blue`, disparar un cambio a `green` y observar cómo Argo Rollouts detiene el avance al 25% y al 50% hasta recibir confirmación.  
Archivo: [`labs/01-rollout-canary.yaml`](./labs/01-rollout-canary.yaml)

1. **Paso 1 — Crea el namespace `aula` (si no existe) y despliega el Rollout inicial (`blue`, 4 réplicas):**
   ```bash
   kubectl create namespace aula --dry-run=client -o yaml | kubectl apply -f -
   kubectl apply -f 03-argo-rollouts/labs/01-rollout-canary.yaml
   kubectl -n aula get rollout kubecafe-canary
   ```
   **Salida esperada:** `DESIRED: 4`, `CURRENT: 4`, `READY: 4`, `STATUS: Healthy`.
2. **Paso 2 — Lanza la nueva versión (`green`) para iniciar el flujo Canary:**
   ```bash
   kubectl -n aula patch rollout kubecafe-canary --type merge -p '{"spec":{"template":{"spec":{"containers":[{"name":"web","image":"argoproj/rollouts-demo:green"}]}}}}'
   ```
3. **Paso 3 — Observa los ReplicaSets (3 Pods `blue` y 1 Pod `green` al 25%, luego 2 y 2 al 50%):**
   ```bash
   kubectl -n aula get rs -l app=kubecafe-canary
   kubectl -n aula get rollout kubecafe-canary -w
   ```
   **Salida esperada:** tras 30s en 25%, pasa a 50% y queda en `STATUS: Paused` esperando promoción manual.
4. **Paso 4 — Promueve (o aborta) el despliegue:**
   ```bash
   # Opción A: si tienes el plugin kubectl argo rollouts:
   kubectl argo rollouts -n aula promote kubecafe-canary

   # Opción B: sin plugin, limpia pauseConditions con kubectl patch:
   kubectl -n aula patch rollout kubecafe-canary --type merge -p '{"status":{"pauseConditions":null}}'
   ```
5. **Paso 5 — Limpieza del Lab 3.1:**
   ```bash
   kubectl delete -f 03-argo-rollouts/labs/01-rollout-canary.yaml
   ```

[↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Lab 3.2 →](#lab-3-2)

---

<a name="lab-3-2"></a>

<a id="-lab-32--despliegue-blue-green-activeservice-y-previewservice"></a>

### <img src="../recursos/titulos/lab-3-2.svg" width="100%" alt="🧪 Lab 3.2 · Despliegue Blue-Green (activeService y previewService)" />

**Objetivo:** Mantener el tráfico de producción en `kubecafe-active` mientras pruebas la nueva versión en `kubecafe-preview` antes de conmutar.  
Archivo: [`labs/02-rollout-bluegreen.yaml`](./labs/02-rollout-bluegreen.yaml)

1. **Paso 1 — Despliega los dos Services y el Rollout Blue-Green:**
   ```bash
   kubectl apply -f 03-argo-rollouts/labs/02-rollout-bluegreen.yaml
   kubectl -n aula get rollout,svc
   ```
2. **Paso 2 — Actualiza la imagen a `green`:**
   ```bash
   kubectl -n aula patch rollout kubecafe-bg --type merge -p '{"spec":{"template":{"spec":{"containers":[{"name":"web","image":"argoproj/rollouts-demo:green"}]}}}}'
   kubectl -n aula get rollout kubecafe-bg
   ```
   **Salida esperada:** el Rollout queda en `Paused` porque `autoPromotionEnabled: false`. `kubecafe-preview` apunta a `green`, mientras `kubecafe-active` sigue sirviendo `blue`.
3. **Paso 3 — Comprueba a qué ReplicaSet apunta cada Service (`preview` vs `active`):**
   ```bash
   kubectl -n aula get svc kubecafe-active kubecafe-preview -o jsonpath='{range .items[*]}{.metadata.name}{" -> "}{.spec.selector.rollouts-pod-template-hash}{"\n"}{end}'
   ```
   **Salida esperada:** hashes de ReplicaSet distintos hasta que ejecutes `promote`.

[← Lab 3.1](#lab-3-1) · [↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Lab 3.3 →](#lab-3-3)

---

<a name="lab-3-3"></a>

<a id="-lab-33--analysistemplate-para-verificación-automática"></a>

### <img src="../recursos/titulos/lab-3-3.svg" width="100%" alt="🧪 Lab 3.3 · AnalysisTemplate para Verificación Automática" />

**Objetivo:** Crear la plantilla de análisis HTTP reutilizable que evaluará si una versión nueva responde `200`.  
Archivo: [`labs/03-analysis-template.yaml`](./labs/03-analysis-template.yaml)

1. **Paso 1 — Registra el `AnalysisTemplate` en el namespace `aula`:**
   ```bash
   kubectl apply -f 03-argo-rollouts/labs/03-analysis-template.yaml
   kubectl -n aula get analysistemplate
   ```
   **Salida esperada:** `tasa-exito-http` listado en `aula`.

[← Lab 3.2](#lab-3-2) · [↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Lab 3.4 →](#lab-3-4)

---

<a name="lab-3-4"></a>

<a id="-lab-34--canary-con-analysistemplate-integrado-analysisrun"></a>

### <img src="../recursos/titulos/lab-3-4.svg" width="100%" alt="🧪 Lab 3.4 · Canary con AnalysisTemplate Integrado (AnalysisRun)" />

**Objetivo:** Conectar el `Rollout` Canary del Lab 3.1 con el `AnalysisTemplate` del Lab 3.3 para validar métricas automáticamente antes de pasar del 25% al 50%.  
Archivo: [`labs/04-rollout-canary-con-analisis.yaml`](./labs/04-rollout-canary-con-analisis.yaml)

1. **Paso 1 — Asegúrate de tener `kubecafe-active` (Lab 3.2) y `tasa-exito-http` (Lab 3.3) aplicados, y despliega el Rollout:**
   ```bash
   kubectl apply -f 03-argo-rollouts/labs/04-rollout-canary-con-analisis.yaml
   ```
2. **Paso 2 — Lanza una actualización de imagen y observa cómo se crea el `AnalysisRun`:**
   ```bash
   kubectl -n aula patch rollout kubecafe-canary-analisis --type merge -p '{"spec":{"template":{"spec":{"containers":[{"name":"web","image":"argoproj/rollouts-demo:green"}]}}}}'
   kubectl -n aula get analysisrun -w
   ```
   **Salida esperada:** Argo Rollouts crea un `AnalysisRun` tras la pausa de 20s. Si falla el `smoke-check` (porque el endpoint no devuelve JSON `{"status":"200"}`), el Rollout hace **rollback automático** (`Degraded`).
3. **Paso 3 — Limpieza de los Labs 3.2, 3.3 y 3.4:**
   ```bash
   kubectl delete -f 03-argo-rollouts/labs/04-rollout-canary-con-analisis.yaml
   kubectl delete -f 03-argo-rollouts/labs/03-analysis-template.yaml
   kubectl delete -f 03-argo-rollouts/labs/02-rollout-bluegreen.yaml
   ```

[← Lab 3.3](#lab-3-3) · [↑ Índice del módulo](#indice-modulo)

---

[← 02 · Workflows](../02-argo-workflows/README.md) · [Inicio](../README.md) · [Índice del curso](../README.md#indice) · [04 · Events →](../04-argo-events/README.md)
