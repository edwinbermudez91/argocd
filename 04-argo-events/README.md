# ⚡ Módulo 04 · Argo Events: Automatización Basada en Eventos (12% CAPA)

> 🎯 **Peso en el examen CNCF CAPA:** **12%** · Aprende la arquitectura desacoplada de **Argo Events**: **`EventSource` → `EventBus` → `Sensor` → `Trigger`**, cómo filtrar eventos y cómo disparar **Argo Workflows** o recursos de Kubernetes automáticamente.

---

## 1. Fundamentos Teóricos (Lo que evalúa CAPA)

### Arquitectura de Argo Events

```mermaid
flowchart LR
    EXT["🌐 Fuente Externa<br/>(Webhook, GitHub, S3, Kafka, Cron)"] --> ES["📡 EventSource<br/>(Escucha y publica eventos)"]
    ES -->|CloudEvents| EB["🚌 EventBus<br/>(NATS JetStream / Kafka)"]
    EB -->|Suscripción| SEN["🧠 Sensor<br/>(Evalúa dependencies & filters)"]
    SEN -->|Dispara| TRG["🚀 Trigger<br/>(Workflow, K8s, HTTP, Slack)"]

    style EXT fill:#0F172A,stroke:#94A3B8,color:#F8FAFC
    style ES fill:#0F172A,stroke:#A855F7,color:#F8FAFC
    style EB fill:#0F172A,stroke:#38BDF8,color:#F8FAFC
    style SEN fill:#0F172A,stroke:#EF7B4D,color:#F8FAFC
    style TRG fill:#0F172A,stroke:#10B981,color:#F8FAFC
```

| Componente | Función exacta en CAPA |
| :--- | :--- |
| **`EventSource`** | Define **de dónde** provienen los eventos externos (Webhook, GitHub, GitLab, Calendar/Cron, Kafka, SQS, S3, Redis, etc.) y los transforma en **CloudEvents**. |
| **`EventBus`** | Es el transporte de mensajería interno que conecta `EventSource` con `Sensor` (por defecto **NATS JetStream** nativo, o Kafka). |
| **`Sensor`** | Escucha uno o varios eventos (`dependencies`), puede aplicar filtros (`filters.data`, `expr`, `time`) y condiciones lógicas (`conditions`, ej. `dep1 && dep2`), y ejecuta uno o más **`triggers`**. |
| **`Trigger`** | La acción final cuando se cumplen las dependencias: crear un **Argo Workflow** (`argoWorkflow`), aplicar un recurso K8s (`k8s`), llamar un webhook HTTP, enviar mensaje a Slack, etc. |

### Puntos Clave de Examen
- **Orden lógico obligatorio:** Sin un **`EventBus`** saludable (`name: default`), ni el `EventSource` ni el `Sensor` podrán intercambiar eventos.
- **Dependencias múltiples y Parametrización:** Un `Sensor` puede esperar a que ocurran 2 eventos distintos (`dep-a && dep-b`) e inyectar campos del payload JSON del evento dentro del `Workflow` usando `parameters` (`src.dependencyName`, `src.dataKey`, `dest`).
- **Seguridad:** Los webhooks pueden validar firmas (ej. `X-Hub-Signature-256` en GitHub) usando un `Secret` de Kubernetes referenciado en el `EventSource`.

---

## 2. Laboratorios Prácticos

> [!NOTE]
> Asegúrate de haber instalado Argo Events en el namespace `argo-events` siguiendo el [Módulo 00](../00-entorno-kind/README.md#3-argo-events-argo-events-namespace).

### 🧪 Lab 4.1 · Crear el `EventBus` (NATS)
Archivo: [`labs/01-eventbus-nats.yaml`](./labs/01-eventbus-nats.yaml)

```bash
kubectl apply -f 04-argo-events/labs/01-eventbus-nats.yaml
kubectl -n argo-events get eventbus,pods
```

### 🧪 Lab 4.2 · Crear un `EventSource` tipo Webhook
Archivo: [`labs/02-eventsource-webhook.yaml`](./labs/02-eventsource-webhook.yaml)

```bash
kubectl apply -f 04-argo-events/labs/02-eventsource-webhook.yaml
kubectl -n argo-events get eventsource,svc
```

### 🧪 Lab 4.3 · Crear un `Sensor` que dispare un `Workflow`
Archivo: [`labs/03-sensor-trigger-workflow.yaml`](./labs/03-sensor-trigger-workflow.yaml)

```bash
kubectl apply -f 04-argo-events/labs/03-sensor-trigger-workflow.yaml
kubectl -n argo-events get sensor
```

Prueba enviando un evento HTTP al `EventSource`:
```bash
kubectl -n argo-events port-forward svc/webhook-kubecafe-eventsource-svc 12000:12000 &
curl -d '{"pedido":"espresso"}' -H "Content-Type: application/json" -X POST http://localhost:12000/pedido
kubectl -n argo get workflows
```

---

⬅️ [Módulo 03: Argo Rollouts (18% CAPA)](../03-argo-rollouts/README.md) · ➡️ [Simulacro Completo CAPA](../05-simulacro-capa/README.md)
