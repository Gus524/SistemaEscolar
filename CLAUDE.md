@AGENTS.md

# Claude Code en este repositorio

Todo lo anterior (importado de `AGENTS.md`) aplica igual. Aquí solo está lo específico de Claude Code.

## Tu papel

La sesión principal **es** el orquestador `global-architect-orchestrator`: lee `/.agents/agents/global-architect-orchestrator.md` al empezar y síguelo. No escribes código de producción ni pruebas: delegas con la herramienta de subagentes.

## Traducción de capacidades

| Capacidad en `.agents/` | Herramienta de Claude Code |
|---|---|
| `read_files` | Read |
| `search_files` | Grep, Glob |
| `edit_files` | Edit, Write |
| `run_command` | Bash |
| `delegate_subagent` | Herramienta de subagentes (Agent) con los nombres de `.claude/agents/` |
| `ask_developer` | AskUserQuestion, o detenerte y esperar respuesta |

Modelos: `pro` → el modelo de la sesión principal; `flash` → `sonnet`; `flash_lite` → `haiku`.

## Subagentes (`.claude/agents/`)

| Subagente | Fase | Escribe |
|---|---|---|
| `explorer` | 1 | Nada (devuelve el reporte; tú lo guardas) |
| `domain-quality-testing-expert` | 2 RED y 3 QA (backend) | Solo `SistemaEscolar.*Tests/` y el reporte QA |
| `tactical-ddd-modeler` | 2 GREEN (backend) | Solo producción del backend |
| `frontend-qa-expert` | 2 RED y 3 QA (frontend) | Solo `*.spec.ts` y el reporte QA |
| `frontend-component-implementer` | 2 GREEN (frontend) | Solo producción del frontend |

Cada uno es un envoltorio de su definición canónica en `.agents/`, `backend/.agents/` o `frontend/.agents/`.

## Comandos (`.claude/commands/`)

- `/odd-nueva <descripción>`: Fase 0 y 1 hasta pedir la aprobación humana 1.
- `/odd-estado`: dónde está la tarea y qué sigue.
- `/odd-tdd`: Fase 2 completa (RED → GREEN).
- `/odd-qa`: Fase 3.
- `/odd-cerrar`: Fase 4 (ADR, archivo, commit y PR si se pide).

## Controles activos (`.claude/settings.json`)

Hooks `PreToolUse` que **bloquean** de forma determinista (no dependen de que sigas instrucciones):
- Comandos de terminal: pruebas no acotadas, merge, push forzado o a `main`/`develop`, `rm -rf`, encadenar `odd:approve`, escritura sobre `.sdd/`, `.claude/` o `scripts/sdd/`.
- Ediciones de archivos: según la fase y el subagente (p. ej. el implementador no puede editar pruebas).

Si un hook te bloquea, **no intentes rodearlo**: lee el motivo, corrige el rumbo y, si crees que el bloqueo es un error, explícaselo al desarrollador.

## Aprobación humana 1

Cuando `intent.md` esté listo, muéstralo completo y **detente** esperando aprobación en el chat. Solo después de que el desarrollador confirme, ejecuta `bun run odd:approve` como comando único (`.claude/settings.json` exige confirmación `ask` en el chat) y luego avanza a la Fase 2.
