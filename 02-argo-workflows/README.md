<a id="-módulo-02--argo-workflows-orquestación-en-kubernetes-36-capa"></a>

# <img src="../recursos/titulos/mod-02.svg" width="100%" alt="⚙️ Módulo 02 · Argo Workflows: Orquestación en Kubernetes (36% CAPA)" />

> [← 01 · Argo CD](../01-argo-cd/README.md) · [Inicio](../README.md) · [Índice del curso](../README.md#indice) · [03 · Rollouts →](../03-argo-rollouts/README.md)

> 🎯 **Peso en el examen CNCF CAPA:** **36%** (el dominio de mayor peso). Aprende a diseñar pipelines nativos de Kubernetes donde **cada paso es un Pod**, usando `Steps`, `DAG`, parámetros, artefactos, `WorkflowTemplate` y `CronWorkflow`.

<a name="indice-modulo"></a>

**En este módulo**

[Fundamentos](#teoria) · [Laboratorios y requisitos](#laboratorios)

- [2.1 · Pasos secuenciales y paralelos](#lab-2-1)
- [2.2 · Pipeline de CI con DAG y dependencias](#lab-2-2)
- [2.3 · WorkflowTemplate con parámetros](#lab-2-3)
- [2.4 · Salidas, condiciones y reintentos](#lab-2-4)
- [2.5 · Programar un CronWorkflow](#lab-2-5)

---

<a name="teoria"></a>

<a id="1-fundamentos-teóricos-lo-que-evalúa-capa"></a>

## <img src="../recursos/titulos/mod-02-seccion-1.svg" width="100%" alt="1. Fundamentos Teóricos (Lo que evalúa CAPA)" />

<a id="conceptos-y-crds-principales"></a>

### <img src="../recursos/titulos/mod-02-tema-1.svg" width="100%" alt="Conceptos y CRDs Principales" />

| Recurso | Propósito |
| :--- | :--- |
| **`Workflow`** | Define una ejecución puntual de un flujo de trabajo (usa `metadata.generateName` para poder lanzarse múltiples veces). |
| **`WorkflowTemplate`** | Plantilla reutilizable con alcance de **Namespace** que puede invocarse desde un `Workflow`, `CronWorkflow` o `Sensor`. |
| **`ClusterWorkflowTemplate`** | Igual que `WorkflowTemplate`, pero con alcance a nivel de **todo el clúster**. |
| **`CronWorkflow`** | Programa la ejecución recurrente de un Workflow usando sintaxis `cron` (ej. `0 * * * *`). |

<a id="tipos-de-templates-en-argo-workflows"></a>

### <img src="../recursos/titulos/mod-02-tema-2.svg" width="100%" alt="Tipos de Templates en Argo Workflows" />

![El Workflow puede usar steps, dag, container, script, resource o suspend. En el DAG, lint y test se ejecutan en paralelo antes de build y notify.](../recursos/diagramas/workflows.svg)

<details>
<summary>Ver diagrama en Mermaid</summary>

```mermaid
flowchart TD
    W["Workflow · spec.entrypoint"] --> S["steps · grupos secuenciales o paralelos"]
    W --> D["dag · dependencias"]:::foco
    W --> C["container / script"]
    W --> R["resource · operación en Kubernetes"]
    W --> P["suspend · pausa"]
    D --> L["lint"]
    D --> T["test"]
    L --> B["build"]
    T --> B
    B --> N["notify"]
    classDef default fill:#E4F0FA,stroke:#14609A,color:#102949
    classDef foco fill:#FFE4D0,stroke:#BC420D,color:#762704
```

</details>

<a id="puntos-clave-de-examen"></a>

### <img src="../recursos/titulos/mod-02-tema-3.svg" width="100%" alt="Puntos Clave de Examen" />
- **`steps` vs `dag`:**
  - En **`steps`**, una lista de listas (`- -`) indica pasos **secuenciales**; varios elementos dentro de la misma sub-lista (`- - a` seguido de `- b`) corren en **paralelo**.
  - En **`dag`**, cada tarea declara explícitamente `dependencies: [tareaA, tareaB]`. Todas las tareas sin dependencias pendientes corren en paralelo.
- **Paso de datos:**
  - **`inputs.parameters` / `outputs.parameters`:** Valores pequeños en texto (JSON, strings, exit codes) pasados entre pasos (`{{tasks.build.outputs.parameters.version}}`).
  - **`artifacts`:** Archivos o directorios completos (tarballs, binarios, reportes) almacenados en S3, MinIO, GCS o GCS/Artifactory.
- **Resiliencia y Limpieza:**
  - `retryStrategy`: Reintenta un paso fallido (`limit`, `retryPolicy: Always | OnFailure | OnError`).
  - `podGC` (`OnPodCompletion`, `OnPodSuccess`, `OnWorkflowCompletion`, `OnWorkflowSuccess`) y `ttlStrategy`: Controlan cuándo se eliminan los Pods/Workflows terminados para no saturar `etcd`.
  - `when`: Ejecución condicional (ej. `when: "{{steps.test.outputs.result}} == ok"`).

[↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Laboratorios →](#laboratorios)

---

<a name="laboratorios"></a>

<a id="2-laboratorios-prácticos"></a>

## <img src="../recursos/titulos/mod-02-seccion-2.svg" width="100%" alt="2. Laboratorios Prácticos" />

> [!NOTE]
> Asegúrate de haber instalado Argo Workflows en el namespace `argo` siguiendo el [Módulo 00](../00-entorno-kind/README.md#1-argo-workflows-argo-namespace) y de tener `export KUBECONFIG="$PWD/.kubeconfig"` desde la raíz del repo.

[↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Lab 2.1 →](#lab-2-1)

---

<a name="lab-2-1"></a>

<a id="-lab-21--steps-secuenciales-y-paralelos"></a>

### <img src="../recursos/titulos/lab-2-1.svg" width="100%" alt="🧪 Lab 2.1 · Steps Secuenciales y Paralelos" />

**Objetivo:** Verificar cómo `- -` crea un paso secuencial y `-` dentro del mismo bloque ejecuta Pods en paralelo.  
Archivo: [`labs/01-hello-steps.yaml`](./labs/01-hello-steps.yaml)

1. **Paso 1 — Lanza el Workflow (usa `kubectl create` porque tiene `generateName`):**
   ```bash
   kubectl create -f 02-argo-workflows/labs/01-hello-steps.yaml
   ```
2. **Paso 2 — Observa el avance hasta `Succeeded`:**
   ```bash
   kubectl -n argo get workflows -w
   ```
   *(Pulsa `Ctrl+C` cuando veas `STATUS: Succeeded`).*
3. **Paso 3 — Inspecciona los 4 Pods creados y sus logs:**
   ```bash
   kubectl -n argo get pods -l workflows.argoproj.io/workflow --sort-by=.metadata.creationTimestamp
   ```
   **Salida esperada:** `pruebas-unitarias` y `escaneo-seguridad` tienen timestamps de inicio simultáneos, después de `preparar-grano` y antes de `empaquetar`.

[↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Lab 2.2 →](#lab-2-2)

---

<a name="lab-2-2"></a>

<a id="-lab-22--pipeline-ci-con-dag-y-dependencias"></a>

### <img src="../recursos/titulos/lab-2-2.svg" width="100%" alt="🧪 Lab 2.2 · Pipeline CI con DAG y Dependencias" />

**Objetivo:** Construir un grafo acíclico dirigido donde `build` espera a que `lint` y `test` terminen correctamente.  
Archivo: [`labs/02-dag-ci-pipeline.yaml`](./labs/02-dag-ci-pipeline.yaml)

1. **Paso 1 — Ejecuta el Workflow DAG:**
   ```bash
   kubectl create -f 02-argo-workflows/labs/02-dag-ci-pipeline.yaml
   ```
2. **Paso 2 — Lista los Pods y verifica el orden de ejecución:**
   ```bash
   kubectl -n argo get workflows
   kubectl -n argo get pods --sort-by=.metadata.creationTimestamp
   ```
   **Salida esperada:** `lint` y `test` corren primero en paralelo; luego `build`; al final `notify`.

[← Lab 2.1](#lab-2-1) · [↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Lab 2.3 →](#lab-2-3)

---

<a name="lab-2-3"></a>

<a id="-lab-23--workflowtemplate-reutilizable-con-parámetros"></a>

### <img src="../recursos/titulos/lab-2-3.svg" width="100%" alt="🧪 Lab 2.3 · WorkflowTemplate Reutilizable con Parámetros" />

**Objetivo:** Definir una plantilla en el namespace `argo` y ejecutarla pasando parámetros dinámicos.  
Archivo: [`labs/03-workflow-template-parametros.yaml`](./labs/03-workflow-template-parametros.yaml)

1. **Paso 1 — Registra la plantilla en Kubernetes:**
   ```bash
   kubectl apply -f 02-argo-workflows/labs/03-workflow-template-parametros.yaml
   kubectl -n argo get workflowtemplates
   ```
2. **Paso 2 — Invoca la plantilla (con CLI `argo` o desde un `Workflow` con `workflowTemplateRef`):**
   ```bash
   # Con CLI argo:
   argo -n argo submit --from workflowtemplate/plantilla-saludo-capa -p estudiante="Edwin" --watch
   ```
   **Salida esperada:** el contenedor imprime `Hola Edwin, preparando certificación CAPA!`.

[← Lab 2.2](#lab-2-2) · [↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Lab 2.4 →](#lab-2-4)

---

<a name="lab-2-4"></a>

<a id="-lab-24--outputsparameters-ejecución-condicional-when-y-retrystrategy"></a>

### <img src="../recursos/titulos/lab-2-4.svg" width="100%" alt="🧪 Lab 2.4 · outputs.parameters, Ejecución Condicional (when) y retryStrategy" />

**Objetivo:** Pasar un parámetro de salida de un paso a otro, tomar una decisión con `when` y configurar reintentos automáticos.  
Archivo: [`labs/04-outputs-when-retry.yaml`](./labs/04-outputs-when-retry.yaml)

1. **Paso 1 — Crea el Workflow y observa qué rama condicional se ejecuta:**
   ```bash
   kubectl create -f 02-argo-workflows/labs/04-outputs-when-retry.yaml
   kubectl -n argo get workflows -w
   ```
2. **Paso 2 — Revisa los Pods creados:**
   ```bash
   kubectl -n argo get pods --sort-by=.metadata.creationTimestamp
   ```
   **Salida esperada:** solo se crea el Pod `publicar-produccion` (porque `estado == aprobado`), mientras que `descartar-lote` queda omitido (*Skipped*).

[← Lab 2.3](#lab-2-3) · [↑ Índice del módulo](#indice-modulo) · [Índice del curso](../README.md#indice) · [Lab 2.5 →](#lab-2-5)

---

<a name="lab-2-5"></a>

<a id="-lab-25--cronworkflow-programado"></a>

### <img src="../recursos/titulos/lab-2-5.svg" width="100%" alt="🧪 Lab 2.5 · CronWorkflow Programado" />

**Objetivo:** Programar la ejecución recurrente de un Workflow evitando ejecuciones solapadas (`concurrencyPolicy: Forbid`).  
Archivo: [`labs/05-cron-workflow.yaml`](./labs/05-cron-workflow.yaml)

1. **Paso 1 — Aplica el `CronWorkflow`:**
   ```bash
   kubectl apply -f 02-argo-workflows/labs/05-cron-workflow.yaml
   kubectl -n argo get cronworkflows
   ```
2. **Paso 2 — Verifica la programación cada 5 minutos (`*/5 * * * *`) o lánzalo manualmente si tienes `argo` CLI:**
   ```bash
   argo -n argo cron get kubecafe-reporte-programado
   ```
3. **Paso 3 — Limpieza del Lab 2.5 (para que no siga creando Workflows en segundo plano):**
   ```bash
   kubectl delete -f 02-argo-workflows/labs/05-cron-workflow.yaml
   ```

[← Lab 2.4](#lab-2-4) · [↑ Índice del módulo](#indice-modulo)

---

[← 01 · Argo CD](../01-argo-cd/README.md) · [Inicio](../README.md) · [Índice del curso](../README.md#indice) · [03 · Rollouts →](../03-argo-rollouts/README.md)
