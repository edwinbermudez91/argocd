<a id="-módulo-04--argo-events-automatización-basada-en-eventos-12-capa"></a>

# <img src="../recursos/titulos/mod-04.svg" width="100%" alt="⚡ Módulo 04 · Argo Events: Automatización Basada en Eventos (12% CAPA)" />

> [← 03 · Rollouts](../03-argo-rollouts/README.md) · [Inicio](../README.md) · [Índice del curso](../README.md#indice) · [05 · Simulacro →](../05-simulacro-capa/README.md)

> 🎯 **Peso en el examen CNCF CAPA:** **12%** · Aprende la arquitectura desacoplada de **Argo Events**: **`EventSource` → `EventBus` → `Sensor` → `Trigger`**, cómo filtrar eventos y cómo disparar **Argo Workflows** o recursos de Kubernetes automáticamente.

<a name="indice-modulo"></a>

**En este módulo**

[Fundamentos](#teoria) · [Laboratorios y requisitos](#laboratorios)

- [4.1 · Crear el EventBus con NATS](#lab-4-1)
- [4.2 · Crear un EventSource con webhook HTTP](#lab-4-2)
- [4.3 · Disparar un Workflow desde un Sensor](#lab-4-3)
- [4.4 · Filtros de datos y parámetros del Sensor](#lab-4-4)

---

<a name="teoria"></a>

<a id="1-fundamentos-teóricos-lo-que-evalúa-capa"></a>

## <img src="../recursos/titulos/mod-04-seccion-1.svg" width="100%" alt="1. Fundamentos Teóricos (Lo que evalúa CAPA)" />

<a id="arquitectura-de-argo-events"></a>

### <img src="../recursos/titulos/mod-04-tema-1.svg" width="100%" alt="Arquitectura de Argo Events" />

![POST /pedido llega al EventSource, viaja por NATS y satisface la dependencia dep-pedido del Sensor. El trigger crea un Workflow en argo.](../recursos/diagramas/events.svg)

<details>
<summary>Ver diagrama en Mermaid</summary>

```mermaid
flowchart TD
    P["POST /pedido · puerto 12000"] --> E["EventSource · webhook-kubecafe"]
    E -->|Evento pedido| B["EventBus · NATS"]
    B --> S["Sensor · dep-pedido"]:::foco
    S --> T["Trigger · k8s create"]
    T --> W["Workflow · namespace argo"]
    classDef default fill:#E4F0FA,stroke:#14609A,color:#102949
    classDef foco fill:#FFE4D0,stroke:#BC420D,color:#762704
```

</details>

| Componente | Función exacta en CAPA |
| :--- | :--- |
| **`EventSource`** | Define **de dónde** provienen los eventos externos (Webhook, GitHub, GitLab, Calendar/Cron, Kafka, SQS, S3, Redis, etc.) y los transforma en **CloudEvents**. |
| **`EventBus`** | Es el transporte de mensajería interno que conecta `EventSource` con `Sensor` (por defecto **NATS JetStream** nativo, o Kafka). |
| **`Sensor`** | Escucha uno o varios eventos (`dependencies`), puede aplicar filtros (`filters.data`, `expr`, `time`) y condiciones lógicas (`conditions`, ej. `dep1 && dep2`), y ejecuta uno o más **`triggers`**. |
| **`Trigger`** | La acción final cuando se cumplen las dependencias: crear un **Argo Workflow** (`argoWorkflow`), aplicar un recurso K8s (`k8s`), llamar un webhook HTTP, enviar mensaje a Slack, etc. |

<a id="puntos-clave-de-examen"></a>

### <img src="../recursos/titulos/mod-04-tema-2.svg" width="100%" alt="Puntos Clave de Examen" />
- **Orden lógico obligatorio:** Sin un **`EventBus`** saludable (`name: default`), ni el `EventSource` ni el `Sensor` podrán intercambiar eventos.
- **Dependencias múltiples y Parametrización:** Un `Sensor` puede esperar a que ocurran 2 eventos distintos (`dep-a && dep-b`) e inyectar campos del payload JSON del evento dentro del `Workflow` usando `parameters` (`src.dependencyName`, `src.dataKey`, `dest`).
- **Seguridad:** Los webhooks pueden validar firmas (ej. `X-Hub-Signature-256` en GitHub) usando un `Secret` de Kubernetes referenciado en el `EventSource`.

[↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Laboratorios →](#laboratorios)

---

<a name="laboratorios"></a>

<a id="2-laboratorios-prácticos"></a>

## <img src="../recursos/titulos/mod-04-seccion-2.svg" width="100%" alt="2. Laboratorios Prácticos" />

> [!NOTE]
> Asegúrate de haber instalado Argo Events en el namespace `argo-events` siguiendo el [Módulo 00](../00-entorno-kind/README.md#3-argo-events-argo-events-namespace) y Argo Workflows en `argo` (porque los Sensors dispararán Workflows), además de `export KUBECONFIG="$PWD/.kubeconfig"`.

[↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Lab 4.1 →](#lab-4-1)

---

<a name="lab-4-1"></a>

<a id="-lab-41--crear-el-eventbus-nats-jetstream"></a>

### <img src="../recursos/titulos/lab-4-1.svg" width="100%" alt="🧪 Lab 4.1 · Crear el EventBus (NATS JetStream)" />

**Objetivo:** Desplegar el bus de mensajería interno obligatorio sin el cual `EventSource` y `Sensor` no pueden comunicarse.  
Archivo: [`labs/01-eventbus-nats.yaml`](./labs/01-eventbus-nats.yaml)

1. **Paso 1 — Aplica el `EventBus` por defecto:**
   ```bash
   kubectl apply -f 04-argo-events/labs/01-eventbus-nats.yaml
   ```
2. **Paso 2 — Espera a que los 3 Pods de NATS estén `Running`:**
   ```bash
   kubectl -n argo-events get eventbus,pods
   ```
   **Salida esperada:** `eventbus/default` y pods `eventbus-default-stan-*` o `nats-*` en estado `Running`.

[↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Lab 4.2 →](#lab-4-2)

---

<a name="lab-4-2"></a>

<a id="-lab-42--crear-un-eventsource-tipo-webhook-http"></a>

### <img src="../recursos/titulos/lab-4-2.svg" width="100%" alt="🧪 Lab 4.2 · Crear un EventSource tipo Webhook HTTP" />

**Objetivo:** Exponer un endpoint HTTP (`POST /pedido` en el puerto `12000`) que convierta peticiones entrantes en CloudEvents.  
Archivo: [`labs/02-eventsource-webhook.yaml`](./labs/02-eventsource-webhook.yaml)

1. **Paso 1 — Aplica el `EventSource`:**
   ```bash
   kubectl apply -f 04-argo-events/labs/02-eventsource-webhook.yaml
   ```
2. **Paso 2 — Verifica que se creó el Pod y el Service del `EventSource`:**
   ```bash
   kubectl -n argo-events get eventsource,svc,pods
   ```
   **Salida esperada:** aparece el Service `webhook-kubecafe-eventsource-svc` escuchando en el puerto `12000`.

[← Lab 4.1](#lab-4-1) · [↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Lab 4.3 →](#lab-4-3)

---

<a name="lab-4-3"></a>

<a id="-lab-43--crear-un-sensor-que-dispare-un-workflow"></a>

### <img src="../recursos/titulos/lab-4-3.svg" width="100%" alt="🧪 Lab 4.3 · Crear un Sensor que Dispare un Workflow" />

**Objetivo:** Conectar el evento `pedido` del `EventSource` con un `Trigger` que cree un Argo Workflow automáticamente.  
Archivo: [`labs/03-sensor-trigger-workflow.yaml`](./labs/03-sensor-trigger-workflow.yaml)

1. **Paso 1 — Aplica el `Sensor`:**
   ```bash
   kubectl apply -f 04-argo-events/labs/03-sensor-trigger-workflow.yaml
   kubectl -n argo-events get sensor,pods
   ```
2. **Paso 2 — Abre un túnel al `EventSource` y envía un evento HTTP `POST`:**
   ```bash
   kubectl -n argo-events port-forward svc/webhook-kubecafe-eventsource-svc 12000:12000 &
   PF_PID=$!
   sleep 2
   curl -i -d '{"pedido":"espresso"}' -H "Content-Type: application/json" -X POST http://localhost:12000/pedido
   ```
   **Salida esperada:** respuesta HTTP `200 OK` (`success`).
3. **Paso 3 — Verifica que se creó el Workflow en el namespace `argo`:**
   ```bash
   kubectl -n argo get workflows
   kill "$PF_PID"
   ```
   **Salida esperada:** aparece un Workflow `evento-kubecafe-xxxxx` en estado `Succeeded`.

[← Lab 4.2](#lab-4-2) · [↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Lab 4.4 →](#lab-4-4)

---

<a name="lab-4-4"></a>

<a id="-lab-44--sensor-con-filtro-de-datos-filtersdata-y-parametrización-del-payload"></a>

### <img src="../recursos/titulos/lab-4-4.svg" width="100%" alt="🧪 Lab 4.4 · Sensor con Filtro de Datos (filters.data) y Parametrización del Payload" />

**Objetivo:** Filtrar eventos para que **solo** se dispare el Workflow cuando `entorno == "produccion"`, e inyectar el campo `version` del JSON dentro del parámetro del Workflow.  
Archivo: [`labs/04-sensor-con-filtro-y-parametros.yaml`](./labs/04-sensor-con-filtro-y-parametros.yaml)

1. **Paso 1 — Aplica el nuevo `Sensor` con filtro y abre el túnel:**
   ```bash
   kubectl apply -f 04-argo-events/labs/04-sensor-con-filtro-y-parametros.yaml
   kubectl -n argo-events port-forward svc/webhook-kubecafe-eventsource-svc 12000:12000 &
   PF_PID=$!
   sleep 2
   ```
2. **Paso 2 — Envía un evento con `entorno: "dev"` (debe ser IGNORADO por `sensor-filtro-produccion`):**
   ```bash
   curl -d '{"entorno":"dev","version":"v1.0.0"}' -H "Content-Type: application/json" -X POST http://localhost:12000/pedido
   kubectl -n argo get workflows | grep deploy-prod || echo "Correcto: no disparó para dev"
   ```
3. **Paso 3 — Envía un evento con `entorno: "produccion"` (debe DISPARAR el Workflow con `v2.4.1`):**
   ```bash
   curl -d '{"entorno":"produccion","version":"v2.4.1"}' -H "Content-Type: application/json" -X POST http://localhost:12000/pedido
   sleep 3
   kubectl -n argo get workflows | grep deploy-prod
   ```
   **Salida esperada:** aparece `deploy-prod-xxxxx` cuyo Pod imprime `Desplegando versión v2.4.1 en producción!`.
4. **Paso 4 — Limpieza del Lab 4.4:**
   ```bash
   kill "$PF_PID"
   kubectl delete -f 04-argo-events/labs/04-sensor-con-filtro-y-parametros.yaml
   ```

[← Lab 4.3](#lab-4-3) · [↑ Índice del módulo](#indice-modulo)

---

[← 03 · Rollouts](../03-argo-rollouts/README.md) · [Inicio](../README.md) · [Índice del curso](../README.md#indice) · [05 · Simulacro →](../05-simulacro-capa/README.md)
