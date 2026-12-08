# Reporte de Resultados: Misión Piloto #1 y Evolución del MVP ODD

**Veredicto:** **MVP VALIDADO EN MODO AGNÓSTICO (PASS).** La Misión Piloto #1 (`cupo-nulo-reinscripcion`) completó las 5 fases del flujo ODD de extremo a extremo sin depender de Claude Code, logrando **−86.1 % de reducción de tokens** en pre-inferencia, **100.0 % de cobertura sobre líneas modificadas**, **0 violaciones de arquitectura (NetArchTest)** y **4/4 oráculos RED íntegros** al finalizar la implementación.

---

## 1. Resumen Ejecutivo (Métricas Verificadas)

| Indicador | Resultado observado | Evidencia verificable |
|---|---|---|
| **Duración total del ciclo (Fase 0 → 4)** | **14 min 24 s** (`00:35:49Z` → `00:50:13Z`) | `specs/archive/2026-12-08-cupo-nulo-reinscripcion/archive-meta.json` |
| **Poda de contexto (Fase 0)** | **16 / 257 archivos** · **8,000 / 57,390 tokens (−86.1 %)** | `specs/archive/2026-12-08-cupo-nulo-reinscripcion/context.md` |
| **TDD Asimétrico (Fase 2)** | **RED → GREEN** · **16/16 pruebas en verde** · **4/4 oráculos intactos** | Commits `67d2705` (producción) y `8fdf3ca` (pruebas) |
| **Cobertura de código modificado (Fase 3)** | **100.0 %** (umbral mínimo: 80 %) · **29/29 unit tests** | `specs/archive/2026-12-08-cupo-nulo-reinscripcion/reports/qa-report.md` |
| **Pruebas de arquitectura (NetArchTest)** | **PASS** (0 violaciones de dependencia ni `IgnoreQueryFilters`) | `qa-report.md` + `archive-meta.json` |
| **Auditoría cualitativa QA** | **`status: PASSED`** (4/4 criterios aprobados) | `specs/archive/2026-12-08-cupo-nulo-reinscripcion/reports/qa-report.md` |
| **Suite de gobernanza del entorno** | **118/118 pruebas en verde** (357 aserciones) · `lint:agents` **PASS** | `bun run test:governance` y `bun run lint:agents` |
| **Archivado y compuerta ADR (Fase 4)** | `ADR_REQUIRED` validado con `ADR-001` · estado final `NO_ACTIVE_SPEC` | `archive-meta.json` |

---

## 2. Evolución Respecto a la Configuración Inicial del MVP

El bundle inicial recibido (`sistemaescolar-odd-mvp.bundle`, commit base `15e8ce4`) implementaba correctamente las 5 fases ODD, PageRank, NetArchTest y TDD asimétrico, pero estaba **acoplado a Claude Code** en su capa de bloqueos en tiempo real y exigía una ceremonia pesada en terminal para la Aprobación Humana 1 (`odd:approve` con TTY y tecleo literal de `"apruebo"`).

### 2.1 Comparativa: MVP Inicial vs. MVP Evolucionado

| Dimensión | Configuración inicial del bundle (`15e8ce4`) | Configuración actual (evolucionada) | Impacto |
|---|---|---|---|
| **Compatibilidad de clientes IA** | Solo capa `.claude/` (`CLAUDE.md`, `.claude/settings.json`, subagentes y comandos). | **Núcleo agnóstico + adaptadores delgados:** Claude Code (`.claude/`), Gemini CLI / Antigravity (`GEMINI.md`, `.gemini/settings.json`), GitHub Copilot (`.github/copilot-instructions.md`) y clientes estándar vía `AGENTS.md` (Codex/GPT, OpenCode, Cursor). | Cualquier desarrollador puede usar su herramienta sin duplicar reglas. |
| **Barreras en herramientas sin hooks `PreToolUse`** | Sin bloqueo en tiempo de commit/push si el cliente no ejecuta `.claude/settings.json`. | **Git hooks universales** (`.githooks/pre-commit`, `.githooks/pre-push` vía `scripts/sdd/hooks/git-guard.ts` + `bun run hooks:install`). | Bloquea código antes de Fase 2, producción antes de RED, alteración de oráculos, edición/renombre de gobernanza y push a `main`/`develop` en **cualquier** IDE o terminal. |
| **Resolución de rutas y raíz del repo** | Dependía de `CLAUDE_PROJECT_DIR` y fallaba en subdirectorios o workspaces con symlinks (`/home -> /var/home`). | `stateRoot()`, `projectRoot()`, `realPathBestEffort()` y `relativeToProject()` en `scripts/sdd/lib/common.ts` soportan `ODD_PROJECT_DIR`, `CLAUDE_PROJECT_DIR`, `GEMINI_PROJECT_DIR`, `git rev-parse --show-toplevel` y symlinks. | Cierra bypasses silenciosos en `guard-edit` y normaliza rutas en telemetría (incluyendo archivos nuevos). |
| **Aprobación Humana 1 (HITL 1)** | Requería abrir terminal externa interactiva (`isTTY`), releer resumen y escribir `"apruebo"`; `pre-tool-command-check` bloqueaba `odd:approve`. | **Aprobación en el chat vía `ask` nativo:** `approve.ts` elimina `isTTY` y `"apruebo"` pero conserva validación de Fase 1, `verify:artifact intent` y huella SHA-256. `pre-tool-command-check.ts` centraliza `decision: 'ask'` para **Claude Code**, **Gemini CLI** y formato **agnóstico (`toolCall`)**. | Reduce la fricción a un solo clic/confirmación en chat sin sacrificar la inmutabilidad criptográfica de `intent.md`. |
| **Protección contra bypasses de hooks** | Bloqueaba `--no-verify` largo en `git commit`; no cubría `git mv`, `-n`, `-c core.hooksPath`, `ODD_GOVERNANCE_MAINTENANCE=1` ni wrappers de `odd:approve`. | Lista blanca estricta `STANDALONE_APPROVE` (rechaza `bash -c`, subshells, encadenamientos `&&`/`;`, `env`, redirecciones); `--no-renames` en `git-guard.ts`; bloqueo de `-n`, `git push --no-verify`, `-c core.hooksPath`, `git config core.hooksPath`, banderas `ODD_*` y `.github/workflows/`. | Cierra vectores reales detectados durante dos rondas de verificación independiente. |
| **Cobertura de pruebas de gobernanza** | 102 pruebas (268 aserciones) en 13 archivos. | **118 pruebas (357 aserciones) en 14 archivos** (+16 pruebas, +89 aserciones). | Cada nuevo adaptador, formato de payload y vector de bypass tiene regresión automatizada. |

### 2.2 Detalle de Cambios por Iteración

#### Iteración A — Agnosticismo multi-herramienta y endurecimiento (commit `a564c7a`, 22 archivos, `+668 / -76`)
- **Adaptadores delgados creados/actualizados:**
  - `GEMINI.md` y `.gemini/settings.json` (`BeforeTool` / `AfterTool` con timeouts en milisegundos `15000`, corregido desde `15` tras auditoría independiente).
  - `.github/copilot-instructions.md` para GitHub Copilot / GPT.
  - `.agents/hooks.json` ampliado para declarar tanto `run_command` como `edit_files`.
  - `AGENTS.md`, `docs/odd/README.md`, `docs/odd/MISION_PILOTO_Y_DEMO.md` y `.agents/memory/adrs/ADR-001-adopcion-entorno-odd.md` actualizados al enfoque multi-herramienta.
- **Barrera universal Git:**
  - `scripts/sdd/hooks/git-guard.ts`, `.githooks/pre-commit`, `.githooks/pre-push` y script `hooks:install` en `package.json`.
  - Uso de `--no-renames` en `git diff --cached` para impedir que `git mv` evada la protección de archivos de gobernanza.
- **Normalización de hooks y rutas:**
  - `scripts/sdd/lib/common.ts`: `gitTopLevel()`, `realPathBestEffort()`, `projectRoot()`, `relativeToProject()`.
  - `scripts/sdd/hooks/guard-edit.ts`, `pre-tool-command-check.ts` y `telemetry.ts`: soporte para payloads de Claude Code, Gemini CLI (`tool_input.path`, `run_shell_command`), formato agnóstico `toolCall` y respaldo `ODD_AGENT_ROLE`.
  - Ampliación de archivos protegidos y auditados en `guard-edit.ts`, `pre-tool-command-check.ts`, `detect-arch-impact.ts` y `scripts/agent-lint/validate-odd.ts` (incluyendo `.gemini/`, `GEMINI.md`, `.githooks/`, `.github/copilot-instructions.md`, `CLAUDE.md` y `.github/workflows/`).

#### Iteración B — HITL 1 en chat con `ask` agnóstico (cambios locales previos al piloto, 18 archivos modificados)
- `scripts/sdd/approve.ts`: elimina `readline`, `isTTY` y el texto `"apruebo"`, conservando las validaciones deterministas (spec activa, Fase 1, `verify:artifact intent` y sellado SHA-256).
- `scripts/sdd/hooks/pre-tool-command-check.ts`:
  - Introduce `decision: 'ask'` en la función pura `evaluateCommand()` con lista blanca exacta `STANDALONE_APPROVE`.
  - Traduce `decision: 'ask'` automáticamente al formato de cada cliente: `hookSpecificOutput.permissionDecision = 'ask'` (Claude Code), `{"decision":"ask","reason":...,"systemMessage":...}` (Gemini CLI y `toolCall`).
  - Añade soporte de `payload.args` (además de `payload.tool_input`) en `pre-tool-command-check.ts`, `guard-edit.ts` y `telemetry.ts`.
- `.claude/settings.json`: mueve `odd:approve` y `scripts/sdd/approve.ts` de `permissions.deny` a `permissions.ask`.
- Reglas, prompts y mensajes (`AGENTS.md`, `CLAUDE.md`, `.agents/agents/global-architect-orchestrator.md`, `.agents/rules/global-orchestration.md`, `.claude/commands/odd-nueva.md`, `.github/copilot-instructions.md`, `phase-advance.ts`, `spec-status.ts`, `docs/odd/*`, `ADR-001`) alineados sin referencias residuales a TTY ni `"apruebo"`.

---

## 3. Resultados de la Misión Piloto #1 (`cupo-nulo-reinscripcion`)

### 3.1 Problema de Negocio Abordado
En el módulo de **Reinscripción**, `ValidarReinscripcionCommandHandler` y `ValidarNuevaMateriaCommandHandler` validaban el cupo directamente en la capa de Aplicación mediante `Disponibles < 1`. Como `Disponibles` es `int?`, en C# la expresión `null < 1` evalúa a `false`, permitiendo inscribir alumnos en grupos con cupo nulo y duplicando lógica de dominio fuera de la entidad.

**Objetivo:** encapsular la invariante en `Domain.Entities.GrupoHorario.TieneCupoDisponible()` (`null`, `0` y negativos → `false`; `>= 1` → `true`) y hacer que ambos handlers deleguen la decisión al dominio lanzando `ApiException` en caso de rechazo.

### 3.2 Ejecución Cronológica por Fase

| Fase | Transición (UTC) | Agente / Actor | Acciones y evidencia |
|---|---|---|---|
| **0. Intake y Pre-inferencia** | `00:35:49Z` (`0 → 1`) | Orquestador | `spec:init --slug=cupo-nulo-reinscripcion --scope=backend --bc=Reinscripcion`. `context:extract` (grafo por símbolos + PageRank, `d = 0.85`) seleccionó **16 de 257 archivos** (**8,000 / 57,390 tokens**, **−86.1 %**). |
| **1. Exploración e Intención** | `00:43:10Z` (`1 → 2`) | `odd-explorer` → Orquestador → **Humano (HITL 1)** | Reporte read-only en `explorer-report.md` y contrato ligero Skill-First en `intent.md` (sin código de implementación). Ambos pasaron `verify:artifact`. El humano revisó `intent.md` en el chat y confirmó `bun run odd:approve` (huella SHA-256 sellada). |
| **2. TDD Asimétrico (RED → GREEN)** | RED `00:46:15Z` · GREEN `00:48:04Z` · `00:48:41Z` (`2 → 3`) | `odd-backend-qa` (RED) → `odd-backend-implementer` (GREEN) | **RED:** 4 archivos de prueba bloqueados con huella SHA-256 (`red_failure: assertion`). **GREEN:** implementación mínima en `GrupoHorario` y ambos handlers (`+14 / -4` líneas netas en producción). `tdd:green`: **16/16 pruebas en verde** con oráculos intactos. Commits atómicos: `67d2705` (producción) y `8fdf3ca` (pruebas). |
| **3. Gobernanza y QA** | `00:49:20Z` · `00:50:09Z` (`3 → 4`) | Scripts deterministas + Agente QA | `qa:init-report` reportó **PASS** en los 4 controles automáticos: cobertura **100.0 %** sobre líneas modificadas (`GrupoHorario.cs` 1/1, `ValidarReinscripcionCommandHandler.cs` 1/1, `ValidarNuevaMateriaCommandHandler.cs` 2/2; 29/29 pruebas unitarias), NetArchTest sin violaciones, 4/4 oráculos intactos y `lint:agents` PASS. Auditoría cualitativa: **`status: PASSED`**. |
| **4. Memoria, ADR y Cierre** | `00:50:13Z` (Archivo) | Orquestador | `adr:check` emitió `ADR_REQUIRED` por la señal `gobernanza` de la rama y validó `.agents/memory/adrs/ADR-001-adopcion-entorno-odd.md`. `spec:archive` movió la evidencia a `specs/archive/2026-12-08-cupo-nulo-reinscripcion/` y dejó el entorno en `NO_ACTIVE_SPEC`. |

### 3.3 Archivos Modificados por el Piloto (`+432 / -4` líneas en 7 archivos)

**Producción (commit `67d2705`):**
- `backend/SistemaEscolarBack/Domain/Entities/GrupoHorario.cs` (`+5`): método `TieneCupoDisponible()` (`Disponibles is >= 1`).
- `backend/SistemaEscolarBack/Application/Features/Reinscripcion/Commands/ValidarReinscripcion/ValidarReinscripcionCommandHandler.cs` (`+2 / -2`): delega validación de cupo a `GrupoHorario.TieneCupoDisponible()`.
- `backend/SistemaEscolarBack/Application/Features/Reinscripcion/Commands/ValidarNuevaMateria/ValidarNuevaMateriaCommandHandler.cs` (`+7 / -2`): mapea `HorariosValidacionDto` a `GrupoHorario` e invoca `TieneCupoDisponible()`.

**Pruebas / Oráculos RED inmutables (commit `8fdf3ca`):**
- `backend/SistemaEscolarBack/SistemaEscolar.UnitTests/Domain/Reinscripcion/GrupoHorarioTests.cs` (`+55`) · SHA-256 `1a4d8f4b…`
- `backend/SistemaEscolarBack/SistemaEscolar.UnitTests/Application/Features/Reinscripcion/Commands/ReinscripcionTestMother.cs` (`+126`) · SHA-256 `c169920e…`
- `backend/SistemaEscolarBack/SistemaEscolar.UnitTests/Application/Features/Reinscripcion/Commands/ValidarReinscripcionCommandHandlerTests.cs` (`+144`) · SHA-256 `28629251…`
- `backend/SistemaEscolarBack/SistemaEscolar.UnitTests/Application/Features/Reinscripcion/Commands/ValidarNuevaMateriaCommandHandlerTests.cs` (`+97`) · SHA-256 `3510e5a9…`

---

## 4. Hallazgos Empíricos del Piloto y Oportunidades de Mejora

La ejecución real en un entorno distinto a Claude Code dejó **3 hallazgos concretos** que conviene documentar y atender en la siguiente iteración:

| # | Hallazgo observado | Causa raíz | Mejora recomendada |
|---|---|---|---|
| **1** | **`reports/telemetry.md` registró `0` acciones y `0` bloqueos.** | `scripts/sdd/hooks/telemetry.ts` solo se ejecuta mediante hooks `PostToolUse` (Claude Code) o `AfterTool` (Gemini CLI). En clientes sin ese hook activo, el archivo `.sdd/telemetry.jsonl` queda vacío. | Emitir eventos de telemetría también directamente desde los scripts CLI del pipeline (`spec:init`, `context:extract`, `odd:approve`, `tdd:red`, `tdd:green`, `phase:advance`, `qa:init-report`, `spec:archive`) para garantizar evidencia auditable en **cualquier** cliente. |
| **2** | **El archivado `specs/archive/.../` quedó sin commitear automáticamente.** | `commit:task` exige una spec activa en `.sdd/active_spec.json`, pero `spec:archive` limpia ese archivo al cerrar la Fase 4. Además, el commit directo fuera del sandbox fue retenido por reglas de permisos. | Añadir soporte en `spec:archive --commit` (o un modo `commit:task --archive <dir>`) para cerrar el commit de evidencia archivada sin intervención manual extra. |
| **3** | **Engram devolvió `unknown_project` para `"sistemaescolar"`.** | El almacén externo Engram aún no tiene registrado el proyecto `sistemaescolar` (ni `.engram/config.json`). No afectó al flujo ODD porque la memoria del proyecto vive en `.agents/memory/` y `specs/archive/`. | Mantener `.agents/memory/` como memoria canónica versionada en Git (agnóstica) y registrar `sistemaescolar` en Engram solo si el equipo adopta ese servidor MCP. |

*Nota adicional de hardening detectada en auditoría:* en `scripts/sdd/hooks/pre-tool-command-check.ts`, ampliar `APPROVE_REF` a `/\bodd:approve\b|\bapprove\.ts\b/` cerraría también rutas partidas como `cd scripts/sdd && bun approve.ts`.

---

## 5. Estado Actual del Repositorio y Pendientes (Sin Push)

Al momento de este reporte, todos los cambios permanecen **solo en local** en la rama `chore/SEP-78`:

- [x] `a564c7a` — Adaptación agnóstica y endurecimiento de hooks (committed en local).
- [x] `67d2705` y `8fdf3ca` — Implementación y pruebas de la Misión Piloto #1 (committed en local).
- [ ] Cambios locales sin commitear de la **Iteración B** (HITL 1 en chat con `decision: 'ask'` agnóstico) + este reporte (`docs/odd/REPORTE_PILOTO_Y_EVOLUCION_MVP.md`).
- [ ] Artefactos archivados de la Misión Piloto #1 en `specs/archive/2026-12-08-cupo-nulo-reinscripcion/` (sin commitear).
- [ ] Revisión humana final, limpieza/organización de commits si se requiere, push y apertura de PR (**Aprobación Humana 2**).
