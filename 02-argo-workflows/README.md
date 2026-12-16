# ⚙️ Módulo 02 · Argo Workflows: Orquestación en Kubernetes (36% CAPA)

> 🎯 **Peso en el examen CNCF CAPA:** **36%** (el dominio de mayor peso). Aprende a diseñar pipelines nativos de Kubernetes donde **cada paso es un Pod**, usando `Steps`, `DAG`, parámetros, artefactos, `WorkflowTemplate` y `CronWorkflow`.

---

## 1. Fundamentos Teóricos (Lo que evalúa CAPA)

### Conceptos y CRDs Principales

| Recurso | Propósito |
| :--- | :--- |
| **`Workflow`** | Define una ejecución puntual de un flujo de trabajo (usa `metadata.generateName` para poder lanzarse múltiples veces). |
| **`WorkflowTemplate`** | Plantilla reutilizable con alcance de **Namespace** que puede invocarse desde un `Workflow`, `CronWorkflow` o `Sensor`. |
| **`ClusterWorkflowTemplate`** | Igual que `WorkflowTemplate`, pero con alcance a nivel de **todo el clúster**. |
| **`CronWorkflow`** | Programa la ejecución recurrente de un Workflow usando sintaxis `cron` (ej. `0 * * * *`). |

### Tipos de Templates en Argo Workflows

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

### Puntos Clave de Examen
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

---

## 2. Laboratorios Prácticos

> [!NOTE]
> Asegúrate de haber instalado Argo Workflows en el namespace `argo` siguiendo el [Módulo 00](../00-entorno-kind/README.md#1-argo-workflows-argo-namespace).

### 🧪 Lab 2.1 · Steps Secuenciales y Paralelos
Archivo: [`labs/01-hello-steps.yaml`](./labs/01-hello-steps.yaml)
- Paso 1 (`preparar-grano`) corre primero.
- Pasos 2a (`pruebas-unitarias`) y 2b (`escaneo-seguridad`) corren **en paralelo**.
- Paso 3 (`empaquetar`) espera a que ambos terminen.

```bash
kubectl create -f 02-argo-workflows/labs/01-hello-steps.yaml
kubectl -n argo get workflows -w
```

### 🧪 Lab 2.2 · Pipeline CI con DAG y Dependencias
Archivo: [`labs/02-dag-ci-pipeline.yaml`](./labs/02-dag-ci-pipeline.yaml)
- `lint` y `test` corren en paralelo.
- `build` tiene `dependencies: [lint, test]`: solo inicia si **ambos** terminan con éxito.
- `notify` depende de `build`.

```bash
kubectl create -f 02-argo-workflows/labs/02-dag-ci-pipeline.yaml
kubectl -n argo get pods -l workflows.argoproj.io/workflow
```

### 🧪 Lab 2.3 · `WorkflowTemplate` Reutilizable con Parámetros
Archivo: [`labs/03-workflow-template-parametros.yaml`](./labs/03-workflow-template-parametros.yaml)

```bash
kubectl apply -f 02-argo-workflows/labs/03-workflow-template-parametros.yaml
kubectl -n argo get workflowtemplates
```

Si tienes instalada la CLI `argo`:
```bash
argo -n argo submit --from workflowtemplate/plantilla-saludo-capa -p estudiante="Edwin" --watch
```

---

⬅️ [Módulo 01: Argo CD (34% CAPA)](../01-argo-cd/README.md) · ➡️ [Módulo 03: Argo Rollouts (18% CAPA)](../03-argo-rollouts/README.md)
