<div align="center">

<img src="./recursos/img/hero-banner-capa.jpg" width="100%" alt="De Cero a CAPA con Argo — Guía de Estudio y Laboratorios Prácticos para la Certificación CNCF CAPA" />

<br><br>

<!-- Fila 1: Badges Principales -->
<p align="center">
  <a href="https://www.cncf.io/training/certification/capa/"><img src="./recursos/insignias/botones/badge-capa.svg" height="26" alt="Certificación CNCF CAPA" /></a>
  <a href="https://argo-cd.readthedocs.io/"><img src="./recursos/insignias/botones/badge-argocd.svg" height="26" alt="GitOps Argo CD v3.6" /></a>
  <a href="./00-entorno-kind/README.md"><img src="./recursos/insignias/botones/badge-kind.svg" height="26" alt="Entorno Kind + Kubernetes" /></a>
  <a href="./LICENSE"><img src="./recursos/insignias/botones/badge-mit.svg" height="26" alt="Licencia MIT" /></a>
</p>

<p align="center">
  <b>Guía completa de estudio y laboratorios prácticos en español para la certificación <a href="https://www.cncf.io/training/certification/capa/">CNCF CAPA (Certified Argo Project Associate)</a>.</b><br>
  Aprende desde la teoría hasta la práctica en un clúster local con <b>Kind</b>, cubriendo los 4 proyectos oficiales del ecosistema Argo.<br>
  <sub>🔗 Basado en el estilo y entorno de laboratorio de <a href="https://github.com/edwinbermudez91/Fundamentos-Kubernetes"><b>Fundamentos-Kubernetes</b></a>.</sub>
</p>

<!-- Barra Limpia de Módulos del Curso -->
<p align="center">
  <a href="./00-entorno-kind/README.md"><img src="./recursos/insignias/botones/mod-00.svg" height="24" alt="00 Entorno Kind" /></a>
  <a href="./01-argo-cd/README.md"><img src="./recursos/insignias/botones/mod-01.svg" height="24" alt="01 Argo CD 34%" /></a>
  <a href="./02-argo-workflows/README.md"><img src="./recursos/insignias/botones/mod-02.svg" height="24" alt="02 Argo Workflows 36%" /></a>
  <a href="./03-argo-rollouts/README.md"><img src="./recursos/insignias/botones/mod-03.svg" height="24" alt="03 Argo Rollouts 18%" /></a>
  <a href="./04-argo-events/README.md"><img src="./recursos/insignias/botones/mod-04.svg" height="24" alt="04 Argo Events 12%" /></a>
  <a href="./05-simulacro-capa/README.md"><img src="./recursos/insignias/botones/mod-05.svg" height="24" alt="05 Simulacro CAPA" /></a>
</p>

</div>

<table align="center">
  <tr>
    <th align="left">🧭 Módulos de Estudio CAPA</th>
    <th align="left">🧪 Laboratorios y Scripts</th>
    <th align="left">📚 Referencia Oficial</th>
  </tr>
  <tr>
    <td valign="top">
      • <a href="./00-entorno-kind/README.md"><b>00 · Entorno Kind + Argo</b></a><br>
      • <a href="./01-argo-cd/README.md"><b>01 · Argo CD (34%)</b></a><br>
      • <a href="./02-argo-workflows/README.md"><b>02 · Argo Workflows (36%)</b></a><br>
      • <a href="./03-argo-rollouts/README.md"><b>03 · Argo Rollouts (18%)</b></a><br>
      • <a href="./04-argo-events/README.md"><b>04 · Argo Events (12%)</b></a><br>
      • <a href="./05-simulacro-capa/README.md"><b>05 · Simulacro CAPA (20 preguntas)</b></a>
    </td>
    <td valign="top">
      • <a href="./preparar.sh"><code>preparar.sh</code></a> — Clúster Kind + Argo CD v3.6.7<br>
      • <a href="./sincronizar.sh"><code>sincronizar.sh</code></a> — Sync de <code>visitas</code><br>
      • <a href="./verificar.sh"><code>verificar.sh</code></a> — Verificación de estado<br>
      • <a href="./proyecto.yaml"><code>proyecto.yaml</code></a> &amp; <a href="./aplicacion.yaml"><code>aplicacion.yaml</code></a><br>
      • <a href="./01-argo-cd/labs">Labs Argo CD</a> · <a href="./02-argo-workflows/labs">Labs Workflows</a><br>
      • <a href="./03-argo-rollouts/labs">Labs Rollouts</a> · <a href="./04-argo-events/labs">Labs Events</a>
    </td>
    <td valign="top">
      • <a href="https://www.cncf.io/training/certification/capa/">Temario Oficial CNCF CAPA</a><br>
      • <a href="https://argo-cd.readthedocs.io/">Documentación Argo CD</a><br>
      • <a href="https://argo-workflows.readthedocs.io/">Documentación Argo Workflows</a><br>
      • <a href="https://argo-rollouts.readthedocs.io/">Documentación Argo Rollouts</a><br>
      • <a href="https://argoproj.github.io/argo-events/">Documentación Argo Events</a><br>
      • <a href="https://github.com/edwinbermudez91/Fundamentos-Kubernetes">Repo Fundamentos-Kubernetes</a>
    </td>
  </tr>
</table>

---

> [!IMPORTANT]
> ### 🎯 Distribución Oficial del Examen CNCF CAPA
> | Dominio | Peso | Enfoque Principal | Módulo |
> | :--- | :---: | :--- | :--- |
> | **Argo Workflows** | **36 %** | `Workflow`, `WorkflowTemplate`, `CronWorkflow`, `DAG`, `Steps`, artefactos y parámetros | [Ir al Módulo 02](./02-argo-workflows/README.md) |
> | **Argo CD** | **34 %** | GitOps, `Application`, `AppProject`, `ApplicationSet`, `selfHeal`, `prune`, *Sync Waves & Hooks* | [Ir al Módulo 01](./01-argo-cd/README.md) |
> | **Argo Rollouts** | **18 %** | Despliegues progresivos **Canary** y **Blue-Green**, `AnalysisTemplate`, `AnalysisRun` y Traffic Routers | [Ir al Módulo 03](./03-argo-rollouts/README.md) |
> | **Argo Events** | **12 %** | `EventSource`, `EventBus` (NATS), `Sensor`, filtros y `Trigger` hacia Workflows/K8s | [Ir al Módulo 04](./04-argo-events/README.md) |

---

## 🗺️ Arquitectura del Ecosistema Argo

```mermaid
flowchart LR
    EV["⚡ Argo Events<br/>(12% · EventSource → EventBus → Sensor)"] -->|Dispara| WF["⚙️ Argo Workflows<br/>(36% · CI / DAG / Steps)"]
    WF -->|Actualiza manifiestos| GIT["📦 Git<br/>(Fuente de Verdad)"]
    GIT -->|Reconcilia| CD["🔄 Argo CD<br/>(34% · GitOps Sync & Health)"]
    CD -->|Despliega| RO["🚀 Argo Rollouts<br/>(18% · Canary / Blue-Green)"]

    style EV fill:#0F172A,stroke:#A855F7,color:#F8FAFC
    style WF fill:#0F172A,stroke:#326CE5,color:#F8FAFC
    style GIT fill:#0F172A,stroke:#38BDF8,color:#F8FAFC
    style CD fill:#0F172A,stroke:#EF7B4D,color:#F8FAFC
    style RO fill:#0F172A,stroke:#10B981,color:#F8FAFC
```

---

## ⚡ Inicio Rápido (Taller Práctico de Argo CD en 90 min)

> [!TIP]
> Si quieres arrancar directo con la práctica de **Argo CD** en Kind antes de profundizar en los demás módulos, ejecuta los 3 scripts base desde la raíz del repositorio. Necesitas **Docker activo, Bash, `curl`, `shasum`, `kind`, `kubectl` y `helm`**.

```bash
# 1. Crear clúster Kind (kind-argocd-lab) e instalar Argo CD v3.6.7
bash preparar.sh
export KUBECONFIG="$PWD/.kubeconfig"

# 2. Desplegar AppProject 'curso' y Application 'visitas' desde Git
bash sincronizar.sh

# 3. Verificar nodos Ready y aplicación Synced + Healthy
bash verificar.sh
```

Para abrir la interfaz web de Argo CD (`https://localhost:8080`, usuario `admin`):
```bash
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d; echo
kubectl -n argocd port-forward svc/argocd-server 8080:443
```

---

## 🎒 Explorador Interactivo de Módulos (Teoría + Laboratorios)

<details open>
<summary><img src="./recursos/insignias/botones/pill-desplegar.svg" height="22" align="absmiddle" alt="Desplegar" /> &nbsp;<b>🧰 Módulo 00 · Entorno de Laboratorio en Kind</b></summary>
<br>

Prepara tu clúster local `kind-argocd-lab` con `preparar.sh` (verificado por SHA-256 usando el instalador de KubeCafé) y consulta los comandos opcionales para instalar **Argo Workflows**, **Argo Rollouts** y **Argo Events**.

* 🚀 [**Abrir Módulo 00**](./00-entorno-kind/README.md) · 🛠️ [`preparar.sh`](./preparar.sh)

</details>

<details>
<summary><img src="./recursos/insignias/botones/pill-desplegar.svg" height="22" align="absmiddle" alt="Desplegar" /> &nbsp;<b>🔄 Módulo 01 · Argo CD: GitOps y Entrega Continua (34% CAPA)</b></summary>
<br>

* **Teoría:** Principios OpenGitOps, arquitectura (`argocd-server`, `repo-server`, `application-controller`), `Synced` vs `Healthy`, `selfHeal`, `prune`, `AppProject`, `ApplicationSet`, *Sync Waves* y *Resource Hooks*.
* **Laboratorios:**
  1. Despliegue declarativo con [`proyecto.yaml`](./proyecto.yaml), [`aplicacion.yaml`](./aplicacion.yaml) y [`sincronizar.sh`](./sincronizar.sh).
  2. Drift Detection (`OutOfSync`), `selfHeal` y diagnóstico de `ComparisonError` / `InvalidSpecError`.
  3. [`01-applicationset-list.yaml`](./01-argo-cd/labs/01-applicationset-list.yaml) y [`02-presync-hook-job.yaml`](./01-argo-cd/labs/02-presync-hook-job.yaml).
* 🚀 [**Entrar al Módulo 01**](./01-argo-cd/README.md)

</details>

<details>
<summary><img src="./recursos/insignias/botones/pill-desplegar.svg" height="22" align="absmiddle" alt="Desplegar" /> &nbsp;<b>⚙️ Módulo 02 · Argo Workflows: Orquestación en Kubernetes (36% CAPA)</b></summary>
<br>

* **Teoría:** `Workflow`, `WorkflowTemplate`, `ClusterWorkflowTemplate`, `CronWorkflow`, templates `steps`, `dag`, `container`, `script`, `resource`, `suspend`, paso de `parameters` y `artifacts`, `retryStrategy` y `podGC`.
* **Laboratorios:**
  1. [`01-hello-steps.yaml`](./02-argo-workflows/labs/01-hello-steps.yaml) — Pasos secuenciales y paralelos.
  2. [`02-dag-ci-pipeline.yaml`](./02-argo-workflows/labs/02-dag-ci-pipeline.yaml) — Pipeline CI en grafo DAG (`lint` + `test` → `build` → `notify`).
  3. [`03-workflow-template-parametros.yaml`](./02-argo-workflows/labs/03-workflow-template-parametros.yaml) — `WorkflowTemplate` parametrizado.
* 🚀 [**Entrar al Módulo 02**](./02-argo-workflows/README.md)

</details>

<details>
<summary><img src="./recursos/insignias/botones/pill-desplegar.svg" height="22" align="absmiddle" alt="Desplegar" /> &nbsp;<b>🚀 Módulo 03 · Argo Rollouts: Despliegues Progresivos (18% CAPA)</b></summary>
<br>

* **Teoría:** `Rollout` vs `Deployment`, estrategia **Canary** (`setWeight`, `pause`), **Blue-Green** (`activeService`, `previewService`, `autoPromotionEnabled`), `AnalysisTemplate` / `AnalysisRun` e integración con Traffic Routers.
* **Laboratorios:**
  1. [`01-rollout-canary.yaml`](./03-argo-rollouts/labs/01-rollout-canary.yaml) — Canary 25% → pausa → 50% → promoción.
  2. [`02-rollout-bluegreen.yaml`](./03-argo-rollouts/labs/02-rollout-bluegreen.yaml) — Blue-Green con `activeService` y `previewService`.
  3. [`03-analysis-template.yaml`](./03-argo-rollouts/labs/03-analysis-template.yaml) — `AnalysisTemplate` HTTP.
* 🚀 [**Entrar al Módulo 03**](./03-argo-rollouts/README.md)

</details>

<details>
<summary><img src="./recursos/insignias/botones/pill-desplegar.svg" height="22" align="absmiddle" alt="Desplegar" /> &nbsp;<b>⚡ Módulo 04 · Argo Events: Automatización Basada en Eventos (12% CAPA)</b></summary>
<br>

* **Teoría:** Arquitectura **`EventSource` → `EventBus` (NATS) → `Sensor` → `Trigger`**, CloudEvents, dependencias múltiples, filtros y parametrización hacia Workflows.
* **Laboratorios:**
  1. [`01-eventbus-nats.yaml`](./04-argo-events/labs/01-eventbus-nats.yaml) — EventBus NATS nativo.
  2. [`02-eventsource-webhook.yaml`](./04-argo-events/labs/02-eventsource-webhook.yaml) — Webhook HTTP en puerto `12000`.
  3. [`03-sensor-trigger-workflow.yaml`](./04-argo-events/labs/03-sensor-trigger-workflow.yaml) — Sensor que dispara un `Workflow`.
* 🚀 [**Entrar al Módulo 04**](./04-argo-events/README.md)

</details>

<details>
<summary><img src="./recursos/insignias/botones/pill-desplegar.svg" height="22" align="absmiddle" alt="Desplegar" /> &nbsp;<b>🎯 Módulo 05 · Simulacro de Examen CNCF CAPA (20 Preguntas)</b></summary>
<br>

Banco de **20 preguntas** ponderadas según los porcentajes oficiales del examen (**36% Workflows · 34% Argo CD · 18% Rollouts · 12% Events**) con respuestas razonadas desplegables.

* 🚀 [**Presentar Simulacro CAPA**](./05-simulacro-capa/README.md)

</details>

---

## 🧹 Cierre y Limpieza

Para conservar el clúster, basta con cerrar la terminal. Si deseas destruir el laboratorio completo:

```bash
kind delete cluster --name argocd-lab --kubeconfig "$PWD/.kubeconfig"
rm -f .kubeconfig*
```

> [!NOTE]
> Este material es de acceso abierto bajo licencia [MIT](./LICENSE) y complementa el workshop [Fundamentos-Kubernetes](https://github.com/edwinbermudez91/Fundamentos-Kubernetes).
