# Arquitectura Objetivo e Instrucciones de Configuración: Entorno Agéntico MVP (ODD)

> **Proyecto:** Gobernanza arquitectónica determinista en entornos de desarrollo asistidos por agentes de inteligencia artificial  
> **Dominio Piloto:** Plataforma de Gestión Escolar — Módulo de Matriculación y Asignación Académica  
> **Paradigma:** ODD (*Organic Driven Development*) — Pipeline determinista de 5 fases + 2 Checkpoints HITL  
> **Naturaleza:** 100% agnóstico al IDE y al LLM (gobernado por `AGENTS.md` + scripts CLI en Bun)  
> **Base de migración:** Carpeta `portable-agent-env/` ya presente en el repositorio destino.

---

## 1. Propósito del Documento y Cambio de Paradigma (SDD → ODD)

Este documento define la **arquitectura objetivo del MVP** y las **instrucciones paso a paso** para adaptar el entorno base ubicado en `portable-agent-env/` (proveniente de un flujo *State/Spec-Driven Development* de 9 fases) hacia un entorno más ágil, personal y sin sobre-ingeniería denominado **ODD (*Organic Driven Development*)**.

### ¿Por qué migrar de SDD (9 fases) a ODD (5 fases)?
El entorno original de `portable-agent-env/` demostró alta efectividad en trazabilidad, memoria y calidad con TDD, pero presentaba dos focos de sobre-ingeniería:
1. **Exceso de fases ceremoniales (0–8):** Obligaba a generar tablas de *Trade-Offs*, *Business Rules* y *Blueprints* extensos incluso para cambios acotados.
2. **Especificaciones infladas (consumo innecesario de tokens):** La fase de especificación solía plasmar casi el código completo para guiar a los agentes de implementación, duplicando trabajo y saturando el presupuesto de tokens del orquestador cuando el *"cómo"* ya reside en las **Skills** del entorno.

**ODD** conserva la disciplina determinista exigida por los objetivos del proyecto de Etapa 5, colapsando la burocracia en **5 fases** apoyadas en cinco pilares no negociables:
1. **Exploración y poda determinista de contexto** (evitar saturación de tokens).
2. **Intención orgánica ligera orientada a Skills + HITL 1:** Especificación declarativa del *qué* e invariantes, prohibiendo código de implementación y delegando el *cómo* a las `SKILL.md` cargadas JIT.
3. **TDD Asimétrico estricto (`RED → GREEN`)** con pruebas acotadas (`test:scoped`).
4. **Barreras deterministas post-inferencia** (AST con Roslyn / `ts-morph`, ESLint, `TenantIsolationFilter` y revisión de QA).
5. **Memoria viva, ADR heurístico-determinista y Archival controlado (HITL 2):** Un script evalúa el `git diff` para determinar si hubo impacto arquitectónico (exigiendo ADR), actualiza `lessons-learned.md`, ejecuta `spec:archive` y somete el PR a aprobación humana sin *auto-merge*.

---

## 2. Arquitectura Objetivo del Entorno Agéntico MVP

### 2.1 Flujo Orgánico de 5 Fases (ODD)

```mermaid
flowchart TD
    REQ(["Solicitud / Tarea<br/>(Feature, Bugfix o Refactor)"]) --> F0

    subgraph F0 ["Fase 0: Intake y Pre-inferencia Determinista"]
        direction TB
        S0["Declaración de alcance (backend | frontend | fullstack)<br/>Script: bun run spec:init"] --> CE["Poda de contexto local<br/>context:extract (Tree-sitter + PageRank)"]
    end

    F0 --> F1

    subgraph F1 ["Fase 1: Exploración e Intención Ligera (Skill-First)"]
        direction TB
        EXP["Subagente explorer (Solo lectura)<br/>Mapeo de contratos y dependencias reales"] --> INT["intent.md ligero (Sin bloques de código)<br/>Lenguaje Ubicuo + Invariantes + Punteros a SKILL.md"]
        INT --> VA["Validación determinista: verify:artifact intent"]
        VA --> HITL1{"Checkpoint HITL 1<br/>¿Aprobación humana de intención?"}
        HITL1 -->|Ajustar| INT
    end

    HITL1 -->|Aprobado| F2

    subgraph F2 ["Fase 2: TDD Asimétrico (RED → GREEN)"]
        direction TB
        RED["Agente QA / TDD (Fase RED)<br/>Carga Skills de Testing · Genera pruebas fallidas"] --> LOCK["Oráculos de prueba bloqueados<br/>(Inmutables para implementación)"]
        LOCK --> GREEN["Agente Implementador (Fase GREEN)<br/>Carga Skills de Arquitectura · Código mínimo (KISS/YAGNI)"]
        GREEN --> TS["Ejecución acotada: bun run test:scoped"]
    end

    F2 --> F3

    subgraph F3 ["Fase 3: Gobernanza AST, Multi-Tenant y QA"]
        direction TB
        AST["Guardianes Estáticos<br/>Roslyn / NetArchTest (.NET) · ts-morph / ESLint (Angular)"] --> MT["Verificación Multi-Tenant<br/>Integridad de TenantIsolationFilter (EF Core 10)"]
        MT --> QA["Revisión QA + Cobertura<br/>bun run qa:coverage + lint:agents"]
        QA --> GATE{"¿Todas las barreras<br/>deterministas en VERDE?"}
    end

    GATE -->|"Fallo (Traza de error)"| GREEN
    GATE -->|Pasa| F4

    subgraph F4 ["Fase 4: Memoria Viva, ADR Determinista, Archival y PR"]
        direction TB
        ARCH_CHK["Script heurístico: bun run adr:check<br/>Analiza git diff por señales de impacto arquitectónico"] --> ARCH_DEC{"¿Impacto arquitectónico<br/>detectado?"}
        ARCH_DEC -->|Sí| ADR["Crear/Actualizar ADR en .agents/memory/adrs/<br/>+ Actualizar catálogo de knowledge"]
        ARCH_DEC -->|No| MEM["Actualizar lessons-learned.md<br/>(si hubo hallazgos)"]
        ADR --> MEM
        MEM --> ARC["Archivado determinista: bun run spec:archive<br/>(Bloquea si falta ADR requerido)"]
        ARC --> PR["Commit atómico + Rama + Pull Request<br/>(Prohibido auto-merge a main)"]
        PR --> HITL2{"Checkpoint HITL 2<br/>Auditoría Tech Lead"}
        HITL2 -->|Cambios| GREEN
        HITL2 -->|Aprobado| DONE(["Fusión controlada a main"])
    end
```

### 2.2 Matriz de Fases ODD y Mapeo de Responsabilidades

| Fase | Nombre | Agente / Rol | Scripts / Herramientas Deterministas | Criterio de Salida |
|---|---|---|---|---|
| **0** | **Intake & Pre-inferencia** | Orquestador (`global-architect-orchestrator`) | `spec:init`, `context:extract` (Tree-sitter + PageRank) | Estado activo creado en `.sdd/` (o `.odd/`) y contexto mínimo podado. |
| **1** | **Exploración e Intención Ligera** | Subagente `explorer` (solo lectura) + Orquestador | `explorer-report.md`, `intent.md` (sin código), `verify:artifact` | **HITL 1:** El desarrollador aprueba `intent.md` (reglas en Lenguaje Ubicuo, invariantes y Skills referenciadas). |
| **2** | **TDD Asimétrico (`RED → GREEN`)** | Agente TDD/QA (RED) → Agente Implementador (GREEN) | Skills JIT, `test:scoped`, `commit:task`, hook `pre-tool-command-check.ts` | Pruebas fallan primero (RED), luego pasan en verde (GREEN) sin modificar los oráculos. |
| **3** | **Gobernanza AST y QA** | Agente Validador / QA | `dotnet build` (Roslyn), NetArchTest, `ts-morph`, ESLint boundaries, `qa:coverage`, `lint:agents` | Cero violaciones de capas, `TenantIsolationFilter` intacto y cobertura mínima aprobada. |
| **4** | **Memoria, ADR Determinista y Archival** | Orquestador + Tech Lead | `adr:check` (detector heurístico), actualización de `memory/*.md`, `spec:archive` | **HITL 2:** ADR generado si `adr:check` lo exige, spec archivado determinísticamente y PR aprobado por humano. |

---

## 3. Inventario de Migración desde `portable-agent-env/`

La carpeta `portable-agent-env/` ya existe en el repositorio. **No debe copiarse a ciegas**: contiene referencias al proyecto anterior (*fideicomisos*, *GeneXus* y *Nx*). Usa esta tabla como lista de control exacta:

| Recurso en `portable-agent-env/` | Acción | Detalle de Adaptación |
|---|---|---|
| `AGENTS.md` | **Adaptar** | Reescribir encabezado al proyecto escolar, cambiar mención de SDD (9 fases) a ODD (5 fases) y reforzar el enfoque *Skill-First* (especificaciones ligeras sin código). |
| `.agents/agents/explorer.md` | **Conservar** | Ya es funcional; verificar que no cite rutas de fideicomisos ni comandos de Nx. |
| `.agents/agents/global-architect-orchestrator.md` | **Adaptar** | Simplificar su máquina de estados de 9 a 5 fases ODD, prohibir que genere bloques de implementación en `intent.md` y exigir `adr:check` + `spec:archive` en Fase 4. |
| `.agents/rules/global-orchestration.md` | **Adaptar** | Reducir la matriz de estados a Fases `0–4`. Definir contrato de `intent.md` ligero (orientado a Skills) y compuerta determinista de cierre (`adr:check` → `spec:archive`). |
| `.agents/rules/memory-bank-protocol.md` | **Conservar y Reforzar** | Mantener el protocolo de lectura/escritura de memoria viva, vinculando la creación de ADRs al dictamen de `bun run adr:check`. |
| `.agents/rules/strict-tdd-chunk-execution.md` | **Adaptar** | Reforzar la regla de **TDD Asimétrico**: el agente implementador tiene prohibido editar los archivos de prueba generados en fase RED. |
| `.agents/rules/subagent-claim-check-protocol.md` | **Conservar** | Mantener formato `SUMMARY` / `TELEMETRY` / `DETAIL`. |
| `.agents/skills/` (SOLID, QA, Docs, Trade-off) | **Conservar y Potenciar** | Reutilizar y convertirlas en la fuente principal del *"cómo"* técnico. `trade-off-analysis` queda como skill invocable cuando `adr:check` o el alcance detecten impacto estructural. |
| `.agents/skills/ubiquitous-language/` | **Reescribir** | Borrar glosario de fideicomisos y poblar con el Lenguaje Ubicuo escolar (*Matrícula, Inscripción, Carga Académica, Seriación, Cupo, Plantel/Tenant, Periodo Lectivo*). |
| `.agents/knowledge/*` | **Reescribir** | Vaciar catálogos anteriores (`active-tenants.md`, `bounded-context-map.md`, `*-abstractions-catalog.md`, `tech-stack-whitelist.md`) y llenarlos con la estructura real de este repositorio. |
| `.agents/memory/*` | **Limpiar** | Conservar estructura de `global-lessons-learned.md` y `adrs/README.md`, pero **eliminar** `ADR-001` a `ADR-004` y todas las lecciones de fideicomisos. |
| `.agents/hooks.json` y `pre-tool-command-check.ts` | **Adaptar** | Corregir la ruta del hook en `hooks.json` a `bun run scripts/sdd/hooks/pre-tool-command-check.ts` (relativa a la raíz) y añadir bloqueo de comandos destructivos o `git merge`/`push --force` a `main`. |
| `backend/.agents/` | **Adaptar** | Conservar agentes DDD/QA y skills de .NET/Hexagonal/CQRS (reforzándolas para que sustituyan al código en specs). **Eliminar** `acl-legacy-integration-expert.md` y `genexus-legacy-invariants.md`. Añadir regla de `TenantIsolationFilter` (EF Core 10) y analizadores Roslyn. |
| `frontend/.agents/` | **Adaptar** | Conservar agentes de UI/QA. **Eliminar toda referencia a Nx** (reemplazar `angular-nx-reactivity` por `angular-signals-reactivity` sin Nx). Incluir patrón `Container/Presentational`, prohibición de *Divitis*, barriles `index.ts` y validación `ts-morph` + `eslint-plugin-boundaries`. |
| `scripts/agent-lint/` | **Conservar y Adaptar** | Mantener íntegro `bun run lint:agents` y ajustar las validaciones para que verifiquen el ciclo ODD (0–4) y el cumplimiento de reglas DRY/Skills. |
| `scripts/sdd/` | **Adaptar y Ampliar** | Conservar `spec-init.ts`, `spec-status.ts`, `phase-advance.ts`, `spec-archive.ts`, `test-scoped.ts`, `qa-global-coverage.ts`, `context-extract.ts`, `commit-task.ts`, `verify-artifact.ts`, `verify-frontend-invariants.ts`, `search-adr.ts`. **Crear nuevo script:** `detect-arch-impact.ts` (expuesto como `adr:check`). Eliminar scripts exclusivos de GeneXus (`verify-ddl-invariants.ts` si no aplica, `"db:sync"` en `package.json`). |

---

## 4. Especificaciones Técnicas de Adaptación por Capa

### 4.1 Correcciones Técnicas Conocidas (Heredadas de `ENVIRONMENT_STATUS.md`)
Antes de dar por bueno el MVP, deben corregirse estos 3 puntos técnicos documentados en la base portable:
1. **Ruta rota en tests de contexto:** En `scripts/sdd/context-extract.test.ts`, actualizar las invocaciones de `scripts/context-extract.ts` a `scripts/sdd/context-extract.ts`.
2. **Script `test:scoped` sin Nx:** En `scripts/sdd/test-scoped.ts` (y su test que daba timeout de 5000 ms), reemplazar cualquier comando `nx test` por el runner nativo de Angular del repositorio (ej. `ng test --watch=false` o Jest/Web Test Runner según `frontend/package.json`) y para backend usar `dotnet test` filtrado por proyecto/capa.
3. **Ruta del Hook de Seguridad:** Verificar que `.agents/hooks.json` ejecute `bun run scripts/sdd/hooks/pre-tool-command-check.ts` desde la raíz del monorrepositorio.

### 4.2 Backend (.NET 10 / C# 14 / Arquitectura Hexagonal + Multi-Tenancy)
* **Stack objetivo:** .NET 10, C# 14 (`records` sellados para Value Objects, constructores primarios), EF Core 10, xUnit.
* **Reglas de gobernanza que deben declararse en `backend/.agents/`:**
  * **Núcleo Puro (`Domain`):** Cero dependencias hacia `Application`, `Infrastructure` o `Presentation`.
  * **Seguridad Multi-Tenant:** Uso obligatorio de *Named Query Filters* en EF Core 10 diferenciando `SoftDeleteFilter` de `TenantIsolationFilter`. Prohibido desactivar `TenantIsolationFilter` globalmente.
  * **Guardianes Deterministas:** Compilación con analizadores Roslyn (`<TreatWarningsAsErrors>true</TreatWarningsAsErrors>`) y pruebas arquitectónicas (`NetArchTest.eNhancedEdition` / `ArchUnitNET`).
* **⚠️ RESTRICCIÓN CRÍTICA PARA LA CONFIGURACIÓN (NO REFACTORIZAR AÚN):**  
  El repositorio actual cuenta con una estructura base en *Clean Architecture* donde el **núcleo presenta dependencias hacia la capa `Application`**. **NO corrijas ni refactorices esta fuga durante la instalación del entorno.** Déjala intacta como deuda arquitectónica base: servirá exactamente como la **Misión Piloto #1** para probar que el entorno agéntico ODD detecta, acota, refactoriza el código bajo TDD estricto y dispara el ADR correspondiente.

### 4.3 Frontend (Angular 18+ sin Nx)
* **Stack objetivo:** Angular 18+ (componentes *standalone*, reactividad con *Signals*), TypeScript estricto, sin Nx.
* **Isomorfismo Arquitectónico por carpetas:** Al no usar Nx, los *Bounded Contexts* del backend se replican por estructura de directorios dentro de `src/app/` (o la ruta real de Angular en el repo):
  * `feature/` → *Smart Components* (Container), coordinan estado y servicios.
  * `data-access/` → Servicios HTTP, DTOs y estado reactivo con *Signals*.
  * `ui/` → *Dumb Components* (Presentational) puros con `input()` / `output()`, cero inyección de servicios de datos.
  * `utility/` → Funciones puras, validadores y tipos compartidos.
  * `index.ts` → Archivo de barril obligatorio como único punto de entrada público entre contextos.
* **Reglas de gobernanza en `frontend/.agents/`:**
  * Bloqueo de importaciones ilegales (ej. `ui/` → `data-access/` o saltarse `index.ts`) mediante `eslint-plugin-boundaries` y scripts AST con `ts-morph` (integrados en `verify-frontend-invariants.ts`).
  * Regla explícita **Anti-Divitis**: exigir etiquetas semánticas HTML5 (`<main>`, `<section>`, `<article>`, `<fieldset>`, `<nav>`) y prohibir anidamientos redundantes de `<div>`.

### 4.4 Pre-Inferencia Determinista (`context:extract`)
* Como MVP inmediato, se mantiene y repara `scripts/sdd/context-extract.ts` para extraer contratos y dependencias mínimas.
* Dejar la interfaz CLI del script preparada (`bun run context:extract --target=<ruta>`) para que en la siguiente iteración (Fase 2 del plan de trabajo) incorpore el grafo de dependencias completo con **Tree-sitter + PageRank** sin cambiar el contrato que consumen los agentes en `AGENTS.md`.

### 4.5 Especificación Ligera Orientada a Skills (`intent.md`)
Para eliminar el desperdicio de tokens del orquestador sin sacrificar precisión técnica, `intent.md` sustituye a los documentos extensos de *Blueprint/Design* de SDD bajo un principio estricto: **la especificación define el QUÉ y las INVARIANTES; las Skills definen el CÓMO.**

* **Estructura obligatoria y compacta de `intent.md`:**
  1. **Objetivo y Alcance:** 2–4 líneas en Lenguaje Ubicuo + lista acotada de archivos/módulos impactados.
  2. **Invariantes y Reglas de Negocio:** Lista concreta de precondiciones, postcondiciones y casos borde (base directa para el Agente TDD en Fase RED).
  3. **Contratos de Frontera (Opcional, solo firmas):** Únicamente nombres de comandos/queries, endpoints o interfaces de puertos nuevos (máximo firmas de tipo, nunca cuerpos de métodos).
  4. **Skills Aplicables (Carga JIT):** Puntero explícito a las `SKILL.md` que el agente TDD y el implementador deben cargar (ej. `hexagonal-clean-architecture`, `ddd-technical-patterns`, `angular-signals-reactivity`).
  5. **Criterios de Aceptación (Checklist):** Condiciones binarias verificables por `test:scoped` y guardianes AST.
* **Regla determinista en `scripts/sdd/verify-artifact.ts`:**
  * Validar que `intent.md` incluya las secciones obligatorias y **rechazar/alertar si contiene bloques extensos de código de implementación** (ej. bloques fenced `csharp`/`typescript` con lógica o cuerpos de métodos > 15 líneas), forzando al orquestador a apoyarse en las Skills en lugar de pre-programar la solución.

### 4.6 Detección Heurística de Impacto Arquitectónico (ADR) y Archival Determinista
Para garantizar que la memoria viva y las decisiones de arquitectura no dependan de la "buena voluntad" probabilística del LLM —ni se conviertan en burocracia para cambios triviales—, la Fase 4 se gobierna de forma determinista mediante dos piezas encadenadas:

1. **Nuevo script `scripts/sdd/detect-arch-impact.ts` (`bun run adr:check`):**
   Analiza el `git diff` de la rama activa (o los archivos modificados frente a `main`) y calcula una heurística determinista de impacto arquitectónico. Devuelve `ADR_REQUIRED` (exit code distinto o señal JSON estructurada) si detecta cualquiera de estas señales:
   * Creación o modificación de archivos de proyecto/dependencias (`*.csproj`, `*.sln`, `package.json`, `angular.json`, `eslint.config.*`, `.editorconfig`).
   * Creación de nuevos *Bounded Contexts*, nuevas capas o cambios en referencias entre proyectos (ej. desacoplar `Domain` de `Application`).
   * Creación o alteración de contratos de **Puertos** (`Ports/`, `Interfaces/`, barriles públicos `index.ts`).
   * Modificaciones en configuración de persistencia, `DbContext`, migraciones o filtros globales (`TenantIsolationFilter` / `SoftDeleteFilter`).
   * Cambios en archivos de gobernanza o pipelines (`.agents/`, `scripts/`, `.github/workflows/`).
   * Umbral heurístico de volumen estructural: cambios que crucen más de una capa simultáneamente (ej. `Domain` + `Application` + `Infrastructure` o `Backend` + `Frontend`).
   * Si no se dispara ninguna señal, devuelve `ADR_OPTIONAL` (ej. un *bugfix* interno dentro de un agregado o un ajuste visual en `ui/`).
2. **Integración determinista con `scripts/sdd/spec-archive.ts` (`bun run spec:archive`):**
   * Al ejecutar `bun run spec:archive`, el script invoca internamente `adr:check`.
   * Si el dictamen es `ADR_REQUIRED`, `spec:archive` **bloquea el archivado** hasta verificar que existe un ADR nuevo o actualizado en `.agents/memory/adrs/` (referenciado en `adrs/README.md`) o un flag explícito de justificación humana (`--no-adr-reason="..."`) aprobado en HITL 2.
   * Una vez validado el ADR (cuando aplica) y verificada la actualización de memoria si hubo hallazgos, `spec:archive` mueve `specs/<slug>/` a `specs/archive/YYYY-MM-DD-<slug>/` y limpia `.sdd/active_spec.json` dejando el entorno en `NO_ACTIVE_SPEC`.

---

## 5. Instrucciones Paso a Paso para Configurar el Entorno (Guía para el Compañero + su IA)

### Prerrequisitos Locales
Verifica antes de iniciar:
```bash
bun --version      # Recomendado >= 1.3.x
dotnet --version   # .NET 10 SDK
node --version     # Node LTS para Angular CLI
git status         # Repositorio Git limpio en una rama nueva (ej. feat/odd-agentic-env)
```

### Paso 1: Crear rama de configuración e inspeccionar rutas reales
Crea una rama dedicada (nunca trabajes directo sobre `main`) e identifica las rutas exactas del backend y frontend actuales del repositorio:
```bash
git checkout -b feat/odd-agentic-env
```
Anota los nombres reales de las carpetas (ej. `backend/` o `src/Backend/`, `frontend/` o `client/`). **Toda referencia en `AGENTS.md` y scripts debe apuntar a las rutas reales del repositorio.**

### Paso 2: Mover e integrar la estructura base desde `portable-agent-env/`
Copia únicamente los activos necesarios hacia la raíz del repositorio (conservando `portable-agent-env/` como respaldo temporal hasta validar, o eliminándola al final del PR):
1. Copiar `AGENTS.md`, `.agents/`, `.sdd/` (o renombrar a `.odd/`), `scripts/agent-lint/` y `scripts/sdd/`.
2. Copiar `backend/.agents/` dentro de la carpeta raíz del backend y `frontend/.agents/` dentro de la carpeta raíz del frontend.
3. Fusionar los scripts útiles de `portable-agent-env/package.json` en el `package.json` raíz del repositorio (excluyendo `db:sync` y cualquier script ajeno al proyecto), añadir `"adr:check": "bun run scripts/sdd/detect-arch-impact.ts"` y `@types/bun` en `devDependencies`.
4. Añadir `.sdd/` (o `.odd/`) al `.gitignore` raíz.

### Paso 3: Limpiar dominio anterior y adaptar a ODD (5 Fases + Skill-First)
1. **Eliminar contenido de Fideicomisos/GeneXus/Nx:**
   * Borrar `ADR-001`..`ADR-004` y vaciar el historial de `global-lessons-learned.md` y `*/memory/*.md` dejando solo sus plantillas de encabezado.
   * Eliminar `backend/.agents/agents/acl-legacy-integration-expert.md` y `backend/.agents/knowledge/genexus-legacy-invariants.md`.
   * Eliminar referencias a Nx en `frontend/.agents/skills/` y renombrar/adaptar `angular-nx-reactivity` → `angular-signals-reactivity`.
2. **Poblar Conocimiento del Dominio Escolar:**
   * Actualizar `.agents/skills/ubiquitous-language/SKILL.md` con los términos del módulo de **Matriculación y Asignación Académica**.
   * Actualizar `.agents/knowledge/bounded-context-map.md`, `tech-stack-whitelist.md`, `backend/.agents/knowledge/backend-tech-stack.md` y `frontend/.agents/knowledge/frontend-tech-stack.md` reflejando el stack real (.NET 10, EF Core 10, Angular 18+ sin Nx).
   * Documentar explícitamente en `backend/.agents/knowledge/backend-architecture.md` el estado actual ("Clean Architecture con fuga temporal de `Application` en el núcleo — pendiente de refactorizar en piloto").
3. **Colapsar la máquina de estados a 5 Fases (0–4) y aplicar Spec Ligera:**
   * Actualizar `AGENTS.md`, `.agents/agents/global-architect-orchestrator.md`, `.agents/rules/global-orchestration.md` y `scripts/sdd/phase-advance.ts` para operar sobre las fases `0` a `4` definidas en la Sección 2.2.
   * Instruir explícitamente en las reglas y orquestador que `intent.md` debe ser ligero, declarativo y referenciar Skills (sin escribir implementaciones completas).
   * Asegurar en `.agents/rules/strict-tdd-chunk-execution.md` la separación asimétrica: fase RED crea pruebas inmutables, fase GREEN implementa sin modificar las pruebas.

### Paso 4: Ajustar Scripts Deterministas, Detector ADR y Linter
1. Reparar las rutas en `scripts/sdd/context-extract.test.ts`.
2. Adaptar `scripts/sdd/test-scoped.ts` para ejecutar `dotnet test` (backend) y el comando de test nativo de Angular sin Nx (frontend), ajustando timeouts si aplica.
3. Adaptar `scripts/sdd/verify-artifact.ts` para validar el formato compacto de `intent.md` (exigiendo referencia a Skills y bloqueando bloques extensos de código de implementación).
4. Crear `scripts/sdd/detect-arch-impact.ts` (`bun run adr:check`) con sus pruebas unitarias, e integrarlo como compuerta obligatoria dentro de `scripts/sdd/spec-archive.ts`.
5. Adaptar `scripts/sdd/verify-frontend-invariants.ts` para validar fronteras de carpetas (`feature/`, `data-access/`, `ui/`, `utility/` + `index.ts`) usando `ts-morph` / ESLint sin depender de `nx.json`.
6. Ajustar `scripts/agent-lint/` para que `bun run lint:agents` valide el nuevo esquema ODD de 5 fases sin falsos positivos.
7. Corregir la ruta del hook en `.agents/hooks.json`.

### Paso 5: Prompt de Arranque para tu Asistente de IA
Puedes copiar y pegar este prompt directamente a tu IA dentro del repositorio para que ejecute los Pasos 2, 3 y 4 bajo tu supervisión:

```text
Lee completamente el archivo ODD_AGENTIC_ARCHITECTURE_MVP.md y revisa la estructura actual del repositorio (rutas reales de backend .NET y frontend Angular sin Nx) junto con el contenido de portable-agent-env/.

Tu objetivo es configurar el entorno agéntico MVP bajo el paradigma ODD (5 fases, 100% agnóstico basado en AGENTS.md + scripts de Bun), siguiendo estas reglas estrictas:
1. NO modifiques ni refactorices todavía el código fuente del backend ni del frontend (en especial, NO corrijas aún la fuga de dependencias de Application en el núcleo del backend; eso se usará después para probar el entorno).
2. Integra y adapta los archivos de portable-agent-env/ hacia la raíz, backend/.agents/ y frontend/.agents/ según la matriz de migración del documento.
3. Elimina toda referencia a fideicomisos, GeneXus y Nx. Limpia los archivos de memory/ dejando solo las plantillas vacías.
4. Colapsa el pipeline de scripts y reglas de 9 fases (SDD) a 5 fases (ODD: 0-Intake/Pre-inferencia, 1-Exploración/Intención Ligera orientada a Skills + HITL 1, 2-TDD Asimétrico RED→GREEN, 3-Gobernanza AST/Multi-Tenant/QA, 4-Memoria/ADR Determinista/Archival/PR + HITL 2).
5. Asegúrate de que `intent.md` sea ligero y orientado a Skills (prohibiendo bloques extensos de código de implementación) y valida esto en `scripts/sdd/verify-artifact.ts`.
6. Implementa `scripts/sdd/detect-arch-impact.ts` (`bun run adr:check`) con reglas heurísticas sobre `git diff` para detectar impacto arquitectónico, e intégralo como compuerta determinista dentro de `scripts/sdd/spec-archive.ts` (incluyendo pruebas unitarias).
7. Repara los fallos conocidos en context-extract.test.ts, adapta test-scoped.ts a .NET 10 + Angular sin Nx, y corrige la ruta de .agents/hooks.json.
8. Al finalizar, ejecuta `bun install`, `bun run lint:agents`, `bun run spec:status`, `bun run adr:check` y `bun test scripts/sdd scripts/agent-lint` y muéstrame la salida real.
```

---

## 6. Validación del MVP y Misión Piloto Inicial

### 6.1 Checklist de Aceptación de la Configuración
El entorno MVP se considera instalado y operativo únicamente cuando todos estos comandos pasen en verde desde la raíz del repositorio:

```bash
bun install
bun run lint:agents                    # ✅ PASS (reglas DRY, formato y esquema ODD 0-4)
bun run spec:status                    # ✅ NO_ACTIVE_SPEC (estado limpio)
bun run adr:check                      # ✅ Ejecución determinista funcional (reporta impacto sobre diff)
bun test scripts/sdd scripts/agent-lint # ✅ 100% tests pasando (incluyendo tests de adr:check)
```

Además, verificar manualmente:
* [ ] Ningún archivo dentro de `.agents/`, `backend/.agents/` o `frontend/.agents/` menciona *fideicomisos*, *GeneXus* o *Nx*.
* [ ] `verify:artifact` rechaza un `intent.md` que incluya código de implementación extenso o que omita punteros a Skills.
* [ ] `spec:archive` bloquea el cierre cuando `adr:check` reporta `ADR_REQUIRED` y no existe ADR registrado.
* [ ] El código de aplicación (.NET y Angular) sigue compilando igual que antes de configurar el entorno (cero cambios funcionales mezclados en este PR).
* [ ] La carpeta `portable-agent-env/` se elimina en el último commit del PR una vez validado todo el entorno.

### 6.2 Misión Piloto #1 (Prueba de Fuego Real del Entorno ODD)
Una vez aprobado e integrado el PR de configuración del entorno, la **primera ejecución real del ciclo ODD (Fases 0 → 4)** será un *Benchmark Nivel 2 (Refactorización Estructural)*:

* **Objetivo de la Misión #1:** Desacoplar las dependencias actuales de `Application` que contaminan el núcleo (`Domain`) del backend para cumplir estrictamente con Arquitectura Hexagonal.
* **Comando de arranque:**
  ```bash
  bun run spec:init --slug=refactor-pure-domain-hexagonal --scope=backend
  ```
* **Qué demostrará esta prueba:**
  1. Que `explorer` mapea con precisión las dependencias ilegales actuales (Fase 1).
  2. Que `intent.md` se mantiene ligero (sin código de implementación) delegando los patrones a las Skills de backend y es aprobado por humano (HITL 1).
  3. Que el flujo TDD Asimétrico genera pruebas de invariantes y arquitectura (Roslyn / NetArchTest en RED) y luego refactoriza el núcleo hasta dejarlo en GREEN con `bun run test:scoped` (Fases 2 y 3).
  4. Que al llegar a Fase 4, `bun run adr:check` **detecta determinísticamente el cambio de fronteras entre `Domain` y `Application`**, dispara la creación de `ADR-001` en `.agents/memory/adrs/`, registra la lección aprendida en `backend/.agents/memory/design-implementation-lessons.md`, archiva con `bun run spec:archive` y prepara el PR para revisión humana (HITL 2).