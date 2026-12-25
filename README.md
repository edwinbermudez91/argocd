<div align="center">

<img src="./recursos/img/portada-capa-marfil.png" width="100%" alt="De Cero a CAPA con Argo — Guía de Estudio y Laboratorios Prácticos para la Certificación CNCF CAPA" />

<br><br>

<!-- Fila 1: Badges Principales -->
<p align="center">
  <a href="https://github.com/edwinbermudez91/argocd/actions/workflows/lint-yaml.yml"><img src="https://github.com/edwinbermudez91/argocd/actions/workflows/lint-yaml.yml/badge.svg" alt="Validar YAML y Scripts" /></a>
  <a href="https://github.com/edwinbermudez91/argocd/actions/workflows/check-links.yml"><img src="https://github.com/edwinbermudez91/argocd/actions/workflows/check-links.yml/badge.svg" alt="Validar Enlaces" /></a>
  <a href="https://www.cncf.io/training/certification/capa/"><img src="./recursos/insignias/botones/badge-capa.svg" height="24" alt="Certificación CNCF CAPA" /></a>
  <a href="https://argo-cd.readthedocs.io/"><img src="./recursos/insignias/botones/badge-argocd.svg" height="24" alt="GitOps Argo CD v3.6" /></a>
  <a href="./00-entorno-kind/README.md"><img src="./recursos/insignias/botones/badge-kind.svg" height="24" alt="Entorno Kind + Kubernetes" /></a>
  <a href="./LICENSE"><img src="./recursos/insignias/botones/badge-mit.svg" height="24" alt="Licencia MIT" /></a>
</p>

<!-- Fila 2: Redes Sociales y Portafolio de Edwin Bermúdez -->
<p align="center">
  <a href="https://edwinbermudez91.github.io/"><img src="./recursos/insignias/botones/soc-web.svg" height="26" alt="Portafolio Web" /></a>
  <a href="https://www.linkedin.com/in/edwin-bermudez-cuervo"><img src="./recursos/insignias/botones/soc-linkedin.svg" height="26" alt="LinkedIn" /></a>
  <a href="https://www.youtube.com/@edwinbermudez91"><img src="./recursos/insignias/botones/soc-youtube.svg" height="26" alt="YouTube @edwinbermudez91" /></a>
  <a href="https://www.instagram.com/ing.edwinbermudez/"><img src="./recursos/insignias/botones/soc-instagram.svg" height="26" alt="Instagram @ing.edwinbermudez" /></a>
  <a href="https://www.credly.com/users/edwin-harley-bermudez-cuervo/"><img src="./recursos/insignias/botones/soc-credly.svg" height="26" alt="Credly" /></a>
  <a href="https://github.com/edwinbermudez91"><img src="./recursos/insignias/botones/soc-github.svg" height="26" alt="GitHub @edwinbermudez91" /></a>
</p>

<p align="center">
  <b>Guía completa de estudio y laboratorios prácticos en español para la certificación <a href="https://www.cncf.io/training/certification/capa/">CNCF CAPA (Certified Argo Project Associate)</a>.</b><br>
  Aprende desde la teoría hasta la práctica en un clúster local con <b>Kind</b>, cubriendo los 4 proyectos oficiales del ecosistema Argo.<br>
  <sub>🔗 Basado en el estilo y entorno de laboratorio de <a href="https://github.com/edwinbermudez91/Fundamentos-Kubernetes"><b>Fundamentos-Kubernetes</b></a>.</sub>
</p>

<a name="indice"></a>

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

[Preparar el entorno](./00-entorno-kind/README.md) · [Arquitectura](#arquitectura) · [Inicio rápido](#inicio-rapido) · [Temario](#temario) · [Limpieza](#limpieza)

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
      • <a href="./01-argo-cd/README.md#laboratorios">Labs Argo CD</a> · <a href="./02-argo-workflows/README.md#laboratorios">Labs Workflows</a><br>
      • <a href="./03-argo-rollouts/README.md#laboratorios">Labs Rollouts</a> · <a href="./04-argo-events/README.md#laboratorios">Labs Events</a>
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

[↑ Índice del curso](#indice)

---

<a name="arquitectura"></a>

<img src="./recursos/titulos/sec-arquitectura.svg" width="100%" alt="Arquitectura del Ecosistema Argo" />

<br>

![Events inicia un Workflow que actualiza Git. Argo CD sincroniza el Rollout y Rollouts gestiona la actualización en Kubernetes.](./recursos/diagramas/ecosistema.svg)

<details>
<summary>Ver diagrama en Mermaid</summary>

```mermaid
flowchart TD
    E["Argo Events · 12 %"] -->|Inicia| W["Argo Workflows · 36 %"]
    W -->|Publica manifiestos| G["Git"]:::foco
    G -->|Estado deseado| C["Argo CD · 34 %"]
    C -->|Aplica el Rollout| R["Argo Rollouts · 18 %"]
    R --> K["Kubernetes"]
    classDef default fill:#E4F0FA,stroke:#14609A,color:#102949
    classDef foco fill:#FFE4D0,stroke:#BC420D,color:#762704
```

</details>

[↑ Índice del curso](#indice)

---

<a name="inicio-rapido"></a>

<img src="./recursos/titulos/sec-inicio.svg" width="100%" alt="Inicio Rápido con Argo CD" />

<br>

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

[↑ Índice del curso](#indice)

---

<a name="temario"></a>

<img src="./recursos/titulos/sec-modulos.svg" width="100%" alt="Explorador de Módulos (Teoría + Labs)" />

<br>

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
* **Laboratorios (paso a paso):**
  1. Despliegue declarativo con [`proyecto.yaml`](./proyecto.yaml), [`aplicacion.yaml`](./aplicacion.yaml) y [`sincronizar.sh`](./sincronizar.sh).
  2. Drift Detection (`OutOfSync`), `selfHeal` y diagnóstico de `ComparisonError` / `InvalidSpecError`.
  3. [`01-applicationset-list.yaml`](./01-argo-cd/labs/01-applicationset-list.yaml) — `ApplicationSet` multi-entorno (`dev` + `staging`).
  4. [`02-presync-hook-job.yaml`](./01-argo-cd/labs/02-presync-hook-job.yaml) & [`03-sync-waves-multi-recurso.yaml`](./01-argo-cd/labs/03-sync-waves-multi-recurso.yaml) — *Sync Waves* (`-1`, `0`, `1`) y *Hooks* (`PreSync` / `PostSync`).
* 🚀 [**Entrar al Módulo 01**](./01-argo-cd/README.md)

</details>

<details>
<summary><img src="./recursos/insignias/botones/pill-desplegar.svg" height="22" align="absmiddle" alt="Desplegar" /> &nbsp;<b>⚙️ Módulo 02 · Argo Workflows: Orquestación en Kubernetes (36% CAPA)</b></summary>
<br>

* **Teoría:** `Workflow`, `WorkflowTemplate`, `ClusterWorkflowTemplate`, `CronWorkflow`, templates `steps`, `dag`, `container`, `script`, `resource`, `suspend`, paso de `parameters` y `artifacts`, `retryStrategy` y `podGC`.
* **Laboratorios (paso a paso):**
  1. [`01-hello-steps.yaml`](./02-argo-workflows/labs/01-hello-steps.yaml) — Pasos secuenciales y paralelos.
  2. [`02-dag-ci-pipeline.yaml`](./02-argo-workflows/labs/02-dag-ci-pipeline.yaml) — Pipeline CI en grafo DAG (`lint` + `test` → `build` → `notify`).
  3. [`03-workflow-template-parametros.yaml`](./02-argo-workflows/labs/03-workflow-template-parametros.yaml) — `WorkflowTemplate` parametrizado.
  4. [`04-outputs-when-retry.yaml`](./02-argo-workflows/labs/04-outputs-when-retry.yaml) — `outputs.parameters`, condicional `when` y `retryStrategy`.
  5. [`05-cron-workflow.yaml`](./02-argo-workflows/labs/05-cron-workflow.yaml) — `CronWorkflow` programado.
* 🚀 [**Entrar al Módulo 02**](./02-argo-workflows/README.md)

</details>

<details>
<summary><img src="./recursos/insignias/botones/pill-desplegar.svg" height="22" align="absmiddle" alt="Desplegar" /> &nbsp;<b>🚀 Módulo 03 · Argo Rollouts: Despliegues Progresivos (18% CAPA)</b></summary>
<br>

* **Teoría:** `Rollout` vs `Deployment`, estrategia **Canary** (`setWeight`, `pause`), **Blue-Green** (`activeService`, `previewService`, `autoPromotionEnabled`), `AnalysisTemplate` / `AnalysisRun` e integración con Traffic Routers.
* **Laboratorios (paso a paso):**
  1. [`01-rollout-canary.yaml`](./03-argo-rollouts/labs/01-rollout-canary.yaml) — Canary 25% → pausa → 50% → promoción.
  2. [`02-rollout-bluegreen.yaml`](./03-argo-rollouts/labs/02-rollout-bluegreen.yaml) — Blue-Green con `activeService` y `previewService`.
  3. [`03-analysis-template.yaml`](./03-argo-rollouts/labs/03-analysis-template.yaml) — `AnalysisTemplate` HTTP.
  4. [`04-rollout-canary-con-analisis.yaml`](./03-argo-rollouts/labs/04-rollout-canary-con-analisis.yaml) — Canary con `AnalysisRun` automático.
* 🚀 [**Entrar al Módulo 03**](./03-argo-rollouts/README.md)

</details>

<details>
<summary><img src="./recursos/insignias/botones/pill-desplegar.svg" height="22" align="absmiddle" alt="Desplegar" /> &nbsp;<b>⚡ Módulo 04 · Argo Events: Automatización Basada en Eventos (12% CAPA)</b></summary>
<br>

* **Teoría:** Arquitectura **`EventSource` → `EventBus` (NATS) → `Sensor` → `Trigger`**, CloudEvents, dependencias múltiples, filtros y parametrización hacia Workflows.
* **Laboratorios (paso a paso):**
  1. [`01-eventbus-nats.yaml`](./04-argo-events/labs/01-eventbus-nats.yaml) — EventBus NATS nativo.
  2. [`02-eventsource-webhook.yaml`](./04-argo-events/labs/02-eventsource-webhook.yaml) — Webhook HTTP en puerto `12000`.
  3. [`03-sensor-trigger-workflow.yaml`](./04-argo-events/labs/03-sensor-trigger-workflow.yaml) — Sensor que dispara un `Workflow`.
  4. [`04-sensor-con-filtro-y-parametros.yaml`](./04-argo-events/labs/04-sensor-con-filtro-y-parametros.yaml) — Sensor con `filters.data` e inyección de parámetros.
* 🚀 [**Entrar al Módulo 04**](./04-argo-events/README.md)

</details>

<details>
<summary><img src="./recursos/insignias/botones/pill-desplegar.svg" height="22" align="absmiddle" alt="Desplegar" /> &nbsp;<b>🎯 Módulo 05 · Simulacro de Examen CNCF CAPA (20 Preguntas)</b></summary>
<br>

Banco de **20 preguntas** ponderadas según los porcentajes oficiales del examen (**36% Workflows · 34% Argo CD · 18% Rollouts · 12% Events**) con respuestas razonadas desplegables.

* 🚀 [**Presentar Simulacro CAPA**](./05-simulacro-capa/README.md)

</details>

[↑ Índice del curso](#indice)

---

<a name="limpieza"></a>

<img src="./recursos/titulos/sec-limpieza.svg" width="100%" alt="Cierre y Limpieza" />

<br>

Para conservar el clúster, basta con cerrar la terminal. Si deseas destruir el laboratorio completo:

```bash
./limpiar.sh
```

<details>
<summary><img src="./recursos/insignias/botones/pill-desplegar.svg" height="20" align="absmiddle" alt="Desplegar" /> &nbsp;<b>✅ Checklist de Progreso — Certificación CNCF CAPA</b></summary>
<br>

- [ ] **Módulo 00 · Entorno Kind:** Clúster `argocd-lab` listo con `./preparar.sh` y verificado con `./verificar.sh`.
- [ ] **Módulo 01 · Argo CD (34%):** `AppProject`, `Application`, `ApplicationSet`, *Sync Waves* y *PreSync Hook*.
- [ ] **Módulo 02 · Argo Workflows (36%):** `Steps`, `DAG`, `WorkflowTemplate`, `outputs`/`when`/`retry` y `CronWorkflow`.
- [ ] **Módulo 03 · Argo Rollouts (18%):** Canary, Blue-Green, `AnalysisTemplate` y promoción/rollback automático.
- [ ] **Módulo 04 · Argo Events (12%):** `EventBus` (NATS), `EventSource` Webhook, `Sensor` con filtros y parámetros hacia Workflows.
- [ ] **Módulo 05 · Simulacro CAPA:** Completar las 20 preguntas y repasar el cheatsheet de comandos CLI.

</details>

> [!NOTE]
> Este material es de acceso abierto bajo licencia [MIT](./LICENSE) y complementa el workshop [Fundamentos-Kubernetes](https://github.com/edwinbermudez91/Fundamentos-Kubernetes) · [CONTRIBUTING.md](./CONTRIBUTING.md) · [SECURITY.md](./SECURITY.md).

<details>
<summary><img src="./recursos/insignias/botones/pill-desplegar.svg" height="20" align="absmiddle" alt="Desplegar" /> &nbsp;<b>🚀 Ecosistema de Repositorios Relacionados</b></summary>
<br>

| Repositorio | Enfoque |
| :--- | :--- |
| [**☸️ `Fundamentos-Kubernetes`**](https://github.com/edwinbermudez91/Fundamentos-Kubernetes) | Punto de partida (7 semanas desde cero hasta Helm y Proyecto Final). |
| [**🛡️ `blindando-kubernetes`**](https://github.com/edwinbermudez91/blindando-kubernetes) | Laboratorios prácticos de seguridad y *hardening* para **CKS**. |
| [**📊 `labs-observabilidad`**](https://github.com/edwinbermudez91/labs-observabilidad) | Laboratorios de observabilidad con Prometheus, Grafana, Cilium y Gateway API. |

</details>

[↑ Índice del curso](#indice) · [Contribuir](./CONTRIBUTING.md) · [Seguridad](./SECURITY.md)
