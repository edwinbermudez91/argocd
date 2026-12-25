<a id="-módulo-05--simulacro-de-examen-cncf-capa-20-preguntas"></a>

# <img src="../recursos/titulos/mod-05.svg" width="100%" alt="🎯 Módulo 05 · Simulacro de Examen CNCF CAPA (20 Preguntas)" />

> [← 04 · Events](../04-argo-events/README.md) · [Inicio](../README.md) · [Índice del curso](../README.md#indice) · [Cierre del curso →](../README.md#limpieza)

> 📋 **Distribución fiel al temario oficial [CNCF CAPA](https://www.cncf.io/training/certification/capa/):**
> **Argo Workflows (36%)** · **Argo CD (34%)** · **Argo Rollouts (18%)** · **Argo Events (12%)**

Responde cada pregunta antes de desplegar la solución razonada.

<a name="indice-modulo"></a>

**En este módulo**

[1–7 · Workflows](#workflows) · [8–14 · Argo CD](#cd) · [15–18 · Rollouts](#rollouts) · [19–20 · Events](#events) · [Guía rápida](#repaso)

---

<a name="workflows"></a>

<a id="-dominio-1--argo-workflows-36--preguntas-1-a-7"></a>

## <img src="../recursos/titulos/mod-05-seccion-1.svg" width="100%" alt="⚙️ Dominio 1 · Argo Workflows (36% — Preguntas 1 a 7)" />

1. **¿Qué recurso debes usar si quieres definir una plantilla reutilizable en un único Namespace para invocarla desde varios Workflows?**
2. **En un template `steps`, ¿cómo haces que dos tareas corran en paralelo?**
3. **¿Cómo ejecutas dos pruebas (`lint` y `test`) en paralelo y una tercera tarea (`publish`) solo si ambas terminan con éxito?**
4. **¿Cuál es la diferencia entre `parameters` y `artifacts` en Argo Workflows?**
5. **¿Qué campo evita que los Pods completados se acumulen indefinidamente en el clúster?**
6. **¿Qué tipo de template usarías para detener un Workflow hasta recibir aprobación manual?**
7. **¿Qué recurso programa la ejecución de un Workflow todos los días a las 02:00 UTC?**

<details>
<summary>✅ Ver respuestas razonadas — Argo Workflows</summary>

1. **`WorkflowTemplate`** (si fuera para todo el clúster, sería `ClusterWorkflowTemplate`).
2. Colocando ambas tareas dentro de la **misma sub-lista** (un solo `- -` seguido de `-` para cada tarea paralela).
3. Usando un template **`dag`** donde `lint` y `test` no tienen dependencias y `publish` declara `dependencies: [lint, test]`.
4. **`parameters`** pasan valores pequeños en texto/string entre pasos; **`artifacts`** transfieren archivos o directorios completos mediante un repositorio de artefactos (ej. S3/MinIO).
5. **`podGC`** (ej. `strategy: OnPodCompletion` o `OnPodSuccess`) y/o **`ttlStrategy`** para el Workflow completo.
6. Un template **`suspend`** (puede reanudarse manualmente con `argo resume` o tras un `duration`).
7. **`CronWorkflow`** con `spec.schedule: "0 2 * * *"`.

</details>

[↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [8–14 · Argo CD →](#cd)

---

<a name="cd"></a>

<a id="-dominio-2--argo-cd-34--preguntas-8-a-14"></a>

## <img src="../recursos/titulos/mod-05-seccion-2.svg" width="100%" alt="🔄 Dominio 2 · Argo CD (34% — Preguntas 8 a 14)" />

8. **¿Qué componente de Argo CD clona el repositorio Git y renderiza los manifiestos Helm/Kustomize/YAML?**
9. **Una aplicación aparece como `Synced` y `Degraded`. ¿Qué significa y qué revisarías primero?**
10. **Una aplicación aparece como `OutOfSync` y `Healthy`. ¿Cómo puede ocurrir esto?**
11. **¿Qué diferencia hay entre `selfHeal: true` y `prune: true` en `syncPolicy.automated`?**
12. **¿Qué error aparece en `Conditions` si el `path` de una `Application` no existe en el repositorio Git?**
13. **¿Cómo ejecutas un `Job` de migración de base de datos justo antes de aplicar el `Deployment` y detienes el Sync si el Job falla?**
14. **¿Qué recurso genera automáticamente una `Application` por entorno (`dev`, `qa`, `prod`) a partir de una lista o estructura de carpetas en Git?**

<details>
<summary>✅ Ver respuestas razonadas — Argo CD</summary>

8. **`argocd-repo-server`**.
9. Significa que el YAML en el clúster coincide exactamente con Git (`Synced`), pero uno o más recursos no están sanos en ejecución (`Degraded`, ej. `CrashLoopBackOff` o `ImagePullBackOff`). Revisaría `kubectl describe pod` y eventos/logs del workload.
10. Alguien modificó manualmente el clúster (por ejemplo, escaló réplicas con `kubectl scale`) sin cambiar Git. Los Pods nuevos corren sanos (`Healthy`), pero el estado vivo ya no coincide con Git (`OutOfSync`).
11. **`selfHeal: true`** revierte cambios manuales hechos en el clúster; **`prune: true`** elimina recursos del clúster que fueron borrados de Git.
12. **`ComparisonError`** (y si el destino o repo viola las reglas de `AppProject`, aparece **`InvalidSpecError`**).
13. Anotando el `Job` con **`argocd.argoproj.io/hook: PreSync`**. Si falla, la fase de sincronización se aborta.
14. **`ApplicationSet`** usando generadores como **`List`** o **`Git`**.

</details>

[↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [15–18 · Rollouts →](#rollouts)

---

<a name="rollouts"></a>

<a id="-dominio-3--argo-rollouts-18--preguntas-15-a-18"></a>

## <img src="../recursos/titulos/mod-05-seccion-3.svg" width="100%" alt="🚀 Dominio 3 · Argo Rollouts (18% — Preguntas 15 a 18)" />

15. **¿Cómo expones una nueva versión al 10 % del tráfico antes de promoverla al 100 % en Argo Rollouts?**
16. **¿Qué ocurre con `setWeight: 10` si NO tienes configurado un Traffic Router (Istio, NGINX, Gateway API)?**
17. **En estrategia `blueGreen`, ¿para qué sirven `activeService` y `previewService`?**
18. **¿Qué recurso define las consultas a Prometheus o Webhooks para validar la salud de un Canary, y qué recurso representa cada ejecución de esa validación?**

<details>
<summary>✅ Ver respuestas razonadas — Argo Rollouts</summary>

15. Configurando `strategy.canary.steps` con **`setWeight: 10`** seguido de **`pause`** (con duración o indefinido).
16. Argo Rollouts ajusta la proporción de **réplicas** del ReplicaSet canary frente al estable para **aproximar** ese porcentaje, en lugar de enrutar exactamente el 10 % de las peticiones HTTP.
17. **`activeService`** apunta a la versión en producción; **`previewService`** apunta a la nueva versión para probarla antes de promoverla a producción.
18. **`AnalysisTemplate`** (o `ClusterAnalysisTemplate`) define la plantilla de métricas; **`AnalysisRun`** es la instancia ejecutada en un despliegue concreto.

</details>

[↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [19–20 · Events →](#events)

---

<a name="events"></a>

<a id="-dominio-4--argo-events-12--preguntas-19-a-20"></a>

## <img src="../recursos/titulos/mod-05-seccion-4.svg" width="100%" alt="⚡ Dominio 4 · Argo Events (12% — Preguntas 19 a 20)" />

19. **Describe el flujo completo de recursos para que un webhook HTTP dispare un Argo Workflow.**
20. **¿Qué recurso permite combinar múltiples eventos (ej. evento A y evento B) y aplicar filtros antes de ejecutar un Trigger?**

<details>
<summary>✅ Ver respuestas razonadas — Argo Events</summary>

19. **`EventSource`** (recibe el webhook y publica un CloudEvent) → **`EventBus`** (NATS JetStream transporta el evento) → **`Sensor`** (evalúa dependencias y filtros) → **`Trigger`** (crea el **`Workflow`**).
20. **`Sensor`**, mediante `spec.dependencies`, `filters` y expresiones lógicas en `triggers[].template.conditions`.

</details>

[↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Guía rápida →](#repaso)

---

<a name="repaso"></a>

<a id="-cheatsheet-rápido-de-examen-cncf-capa"></a>

## <img src="../recursos/titulos/mod-05-seccion-5.svg" width="100%" alt="⚡ Cheatsheet Rápido de Examen CNCF CAPA" />

| Dominio | Comandos clave | Documentación oficial |
| :--- | :--- | :--- |
| **Argo CD (34%)** | `argocd app list` · `argocd app sync <app>` · `argocd app diff <app>` · `argocd app history <app>` · `argocd app rollback <app> <rev>` | [Docs Argo CD](https://argo-cd.readthedocs.io/) |
| **Argo Workflows (36%)** | `argo submit -n argo <wf.yaml> --watch` · `argo list -n argo` · `argo logs -n argo <wf>` · `argo retry -n argo <wf>` · `argo lint <wf.yaml>` | [Docs Argo Workflows](https://argo-workflows.readthedocs.io/) |
| **Argo Rollouts (18%)** | `kubectl argo rollouts get rollout <name> --watch` · `kubectl argo rollouts promote <name>` · `kubectl argo rollouts abort <name>` · `kubectl argo rollouts undo <name>` | [Docs Argo Rollouts](https://argo-rollouts.readthedocs.io/) |
| **Argo Events (12%)** | `kubectl get eventbus,eventsource,sensor -n argo-events` · `kubectl logs -l eventsource-name=<name> -n argo-events` · `kubectl logs -l sensor-name=<name> -n argo-events` | [Docs Argo Events](https://argoproj.github.io/argo-events/) |

[↑ Índice del módulo](#indice-modulo)

---

[← 04 · Events](../04-argo-events/README.md) · [Inicio](../README.md) · [Índice del curso](../README.md#indice) · [Cierre del curso →](../README.md#limpieza)
