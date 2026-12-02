# Estado Actual y Guía de Portabilidad del Entorno Agéntico

> **Generado:** 2026-12-01  
> **Repositorio origen:** `fideicomisosmigracion` (rama `feat/frontend-architecture`, commit `cffbef6`)  
> **Arquitectura:** State-Driven Development (SDD) determinista de 9 fases (0–8) con jerarquía de agentes raíz, backend (.NET 10 / DDD) y frontend (Angular / Nx).

---

## 1. Estado Actual General del Entorno

### 1.1 Salud y Verificación Actual
- **Linter de Gobernanza (`bun run lint:agents`):** ✅ **PASS** — Todas las validaciones de formato de agentes/skills, reglas DRY y uso de scripts SDD pasan sin errores.
- **Estado de Especificación Activa (`bun run spec:status`):** `NO_ACTIVE_SPEC` — No hay ningún spec en curso dentro de `.sdd/active_spec.json` (entorno limpio).
- **Suite de Tests de Scripts (`bun test scripts/sdd scripts/agent-lint`):** ⚠️ **40 pasan / 6 fallan** (46 tests en 12 archivos):
  - `scripts/agent-lint/__tests__/agent-lint.test.ts`: ✅ 8/8 pasan.
  - `scripts/sdd/__tests__/*.test.ts`: ✅ 32/33 pasan.
  - **Fallos conocidos:**
    1. `scripts/sdd/context-extract.test.ts` (5 tests): invoca `scripts/context-extract.ts` en lugar de `scripts/sdd/context-extract.ts` (ruta antigua previa a la reorganización bajo `scripts/sdd/`).
    2. `scripts/sdd/__tests__/test-scoped.test.ts` (1 test): timeout de 5000 ms al intentar ejecutar pruebas de frontend (`--scope=frontend`).
- **Especificaciones en el repositorio origen:**
  - 7 especificaciones archivadas en `specs/archive/` (incluyendo `2026-08-24-global-frontend-architecture`).
  - 10 carpetas en `specs/` (no incluidas en este paquete portable para mantenerlo limpio para otro entorno).

### 1.2 Evolución Reciente (Git)
- `cffbef6`: Cierre de iteración de arquitectura general de frontend (interceptores, API services, paged data, alert service global compartido y tests de ejemplo), con actualización de *lessons learned* y validación de flujo SDD.
- `a710dd0`: Refactorización de commands en `productos` para mejorar calidad de código con la nueva arquitectura de agentes.

---

## 2. Arquitectura del Entorno Agéntico

El entorno opera bajo un **Pipeline SDD determinista (Estados 0 a 8)** gobernado por `AGENTS.md` y `.agents/rules/global-orchestration.md`:

| Fase | Estado | Descripción | Script Principal |
|---|---|---|---|
| **0** | Intake | Declaración de alcance (`backend`, `frontend`, `fullstack`) | `bun run spec:init --slug=<slug> --scope=<scope>` |
| **1** | Exploration | Subagente `explorer` genera `specs/<slug>/explorer-report.md` | `bun run phase:advance --from=1 --to=2` |
| **2** | Trade-Offs | Tabla comparativa de opciones arquitectónicas y decisión | `bun run phase:advance --from=2 --to=3` |
| **3** | Business Rules | Validación de reglas de Domain AR, Application e Infra/UI | `bun run phase:advance --from=3 --to=4` |
| **4** | Blueprint | Generación de `design.md` (solo contratos) y `tasks.md` | `bun run verify:artifact design` + `phase:advance` |
| **5** | Chunks | Ejecución por chunks TDD, `manifest:create` y commits por unidad | `bun run chunk:tasks`, `test:scoped`, `commit:task` |
| **6** | QA | Reporte cualitativo y cobertura mínima del 80% | `bun run qa:init-report`, `qa:coverage`, `phase:advance` |
| **7** | ADR & Memory | Registro de ADRs, actualización de `README.md` del BC y memoria | `bun run phase:advance --from=7 --to=8` |
| **8** | Archival | Archivado del spec y cierre del pipeline | `bun run spec:archive` |

---

## 3. Inventario Completo Incluido en esta Carpeta Portable

### 3.1 Entrada Raíz y Configuración
- `AGENTS.md` — Router principal del entorno y carga JIT de contexto.
- `package.json` — Registro de scripts CLI SDD, linter (`lint:agents`) y `@types/bun`.
- `.gitignore` — Ignora `.sdd/` (estado SDD local), `.atl/`, `.obsidian/`, `.idea/`.
- `.sdd/.gitkeep` — Directorio de estado activo del pipeline SDD.
- `docs/arquitectura-agentica/` — Documentación conceptual y operativa del entorno agéntico (`README.md`, `01-principios-y-filosofia.md`, `02-catalogo-de-agentes-y-skills.md`, `03-flujos-sdd-y-protocolos-de-ejecucion.md`, `04-herramientas-cli-y-beneficios.md`, `prompt.md`).

### 3.2 Capa Raíz (`.agents/`)
- **Agentes (`.agents/agents/`):**
  - `global-architect-orchestrator.md` — Orquestador principal (`mainAgent: true`, modelo `pro`).
  - `explorer.md` — Subagente de exploración de solo lectura (`model: flash`, contrato `SUMMARY` / `TELEMETRY` / `DETAIL`).
- **Reglas (`.agents/rules/`):**
  - `global-orchestration.md` — Matriz de estados 0–8, invariantes globales y esquemas `ask_question`.
  - `memory-bank-protocol.md` — Protocolo de lectura/escritura de memoria y lecciones aprendidas.
  - `strict-tdd-chunk-execution.md` — Ejecución estricta por chunks TDD.
  - `subagent-claim-check-protocol.md` — Formato de respuesta y verificación de subagentes.
- **Skills Globales (`.agents/skills/`):**
  - `code-documentation-philosophy/SKILL.md`
  - `qa-coverage-enforcement/SKILL.md`
  - `solid-design-principles/SKILL.md`
  - `trade-off-analysis/SKILL.md`
  - `ubiquitous-language/SKILL.md`
- **Hooks (`.agents/hooks.json` y `.agents/scripts/sdd/hooks/`):**
  - `hooks.json` — Guard de seguridad `PreToolUse` sobre `run_command`.
  - `pre-tool-command-check.ts` — Script de validación de comandos (idéntico al ubicado en `scripts/sdd/hooks/pre-tool-command-check.ts`).
  - *Nota técnica:* `hooks.json` apunta a `bun run ../scripts/sdd/hooks/pre-tool-command-check.ts` (asumiendo ejecución desde `.agents/`). Si tu runner ejecuta hooks desde la raíz del repo, ajusta la ruta a `bun run scripts/sdd/hooks/pre-tool-command-check.ts`.
- **Conocimiento (`.agents/knowledge/`)** *(específico de proyecto — ver Sección 4)*:
  - `active-tenants.md`, `backend-abstractions-catalog.md`, `bounded-context-map.md`, `frontend-abstractions-catalog.md`, `tech-stack-whitelist.md`.
- **Memoria y ADRs (`.agents/memory/`)** *(específico de proyecto — ver Sección 4)*:
  - `global-lessons-learned.md`
  - `adrs/README.md`, `ADR-001-domain-error-architecture.md`, `ADR-002-open-host-service-proyeccion-producto-port.md`, `ADR-003-minimal-api-migration.md`, `ADR-004-global-frontend-architecture.md`.

### 3.3 Capa Backend (`backend/.agents/`)
- **Agentes:** `tactical-ddd-modeler.md`, `acl-legacy-integration-expert.md`, `domain-quality-testing-expert.md`.
- **Reglas:** `domain-error-policy.md`.
- **Skills:** `orchestrator-backend-ddd`, `hexagonal-clean-architecture`, `ddd-technical-patterns`, `cqrs-application-handlers`, `dotnet-testing-strategy`.
- **Conocimiento:** `backend-architecture.md`, `backend-tech-stack.md`, `genexus-legacy-invariants.md`.
- **Memoria:** `design-implementation-lessons.md`, `qa-testing-lessons.md`.

### 3.4 Capa Frontend (`frontend/.agents/`)
- **Agentes:** `frontend-component-implementer.md`, `frontend-qa-expert.md`.
- **Skills:** `orchestrator-frontend-ui`, `frontend-atomic-design`, `angular-nx-reactivity`, `angular22-signal-forms`, `frontend-ui-adapters`, `frontend-testing-strategy`.
- **Conocimiento:** `frontend-architecture.md`, `frontend-tech-stack.md`.
- **Memoria:** `design-implementation-lessons.md`, `qa-testing-lessons.md`.

### 3.5 Scripts CLI y Linter (`scripts/`)
- **`scripts/sdd/` (14 scripts CLI + hook + 11 suites de test):**
  - Ciclo de vida de specs: `spec-init.ts`, `spec-status.ts`, `phase-advance.ts`, `spec-archive.ts`.
  - Gestión de tareas y chunks: `chunk-tasks.ts`, `next-task.ts`, `mark-task.ts`, `task-stash.ts`, `manifest-create.ts`, `commit-task.ts`.
  - Verificación y QA: `verify-artifact.ts`, `verify-ddl-invariants.ts`, `verify-frontend-invariants.ts`, `test-scoped.ts`, `qa-init-report.ts`, `qa-global-coverage.ts`.
  - Contexto y ADRs: `context-extract.ts`, `search-adr.ts`.
  - Seguridad: `hooks/pre-tool-command-check.ts`.
- **`scripts/agent-lint/` (Linter de gobernanza):**
  - `index.ts`, `validate-formats.ts`, `validate-dry.ts`, `validate-sdd-script-usage.ts`, `__tests__/agent-lint.test.ts`.

---

## 4. Qué Reutilizar Directamente vs. Qué Adaptar en Otro Entorno

| Categoría | Reutilizable tal cual | Requiere adaptación al nuevo proyecto |
|---|---|---|
| **Core SDD** | `AGENTS.md`, `.agents/rules/*`, `.agents/agents/*`, `scripts/sdd/*`, `scripts/agent-lint/*`, `.agents/hooks.json` | Ajustar `scripts/sdd/test-scoped.ts`, `verify-ddl-invariants.ts` y `verify-frontend-invariants.ts` si cambia el stack (.NET / Angular) o rutas `backend/` / `frontend/` |
| **Skills** | `solid-design-principles`, `trade-off-analysis`, `code-documentation-philosophy`, `qa-coverage-enforcement`, y skills de DDD/Angular si se mantiene el stack | `ubiquitous-language` (contiene glosario de fideicomisos) y skills de stack si el destino usa otro lenguaje/framework |
| **Knowledge** | Estructura de catálogos | `active-tenants.md`, `bounded-context-map.md`, `genexus-legacy-invariants.md`, `*-abstractions-catalog.md`, `tech-stack-whitelist.md` |
| **Memory & ADRs** | Estructura de `adrs/README.md` y formato de `lessons-learned.md` | Limpiar `global-lessons-learned.md`, `ADR-001`..`ADR-004` y `*/memory/*.md` si es un proyecto nuevo desde cero |

---

## 5. Instrucciones de Instalación en Otro Repositorio

### Prerrequisitos
- **Bun** (probado con `v1.3.11`)
- **Git** (inicializado en el repositorio destino para `commit:task`, `verify:ddl` y `verify:frontend-invariants`)
- Opcional según stack: **.NET SDK** (backend) y **Node/Nx/Angular** (frontend)

### Pasos de Instalación
1. **Copiar el contenido** de `portable-agent-env/` a la raíz del repositorio destino:
   ```bash
   cp -a portable-agent-env/.agents /ruta/al/nuevo-repo/
   cp -a portable-agent-env/AGENTS.md /ruta/al/nuevo-repo/
   cp -a portable-agent-env/.sdd /ruta/al/nuevo-repo/
   mkdir -p /ruta/al/nuevo-repo/scripts
   cp -a portable-agent-env/scripts/sdd /ruta/al/nuevo-repo/scripts/
   cp -a portable-agent-env/scripts/agent-lint /ruta/al/nuevo-repo/scripts/
   # Si el nuevo repo tiene backend/ y frontend/:
   mkdir -p /ruta/al/nuevo-repo/backend /ruta/al/nuevo-repo/frontend
   cp -a portable-agent-env/backend/.agents /ruta/al/nuevo-repo/backend/
   cp -a portable-agent-env/frontend/.agents /ruta/al/nuevo-repo/frontend/
   ```
2. **Integrar `package.json`:**
   - Si el repositorio destino no tiene `package.json` en la raíz, copia `portable-agent-env/package.json`.
   - Si ya tiene uno, fusiona la sección `"scripts"` (excluyendo `"db:sync"` si no usas `scripts/utils/scaffold.ts`) y `"devDependencies": { "@types/bun": "latest" }`.
3. **Instalar dependencias y verificar:**
   ```bash
   cd /ruta/al/nuevo-repo
   bun install
   bun run lint:agents
   bun run spec:status
   ```
4. **Inicializar la primera especificación (Fase 0 -> Fase 1):**
   ```bash
   bun run spec:init --slug=mi-primer-feature --scope=backend
   ```
