# Entorno agéntico del SistemaEscolar (ODD)

Repositorio del **SistemaEscolar** (backend .NET 8 + frontend Angular 20). El desarrollo asistido por IA se gobierna con el flujo **ODD (Organic Driven Development)**: 5 fases con compuertas deterministas (scripts y pruebas) y 2 aprobaciones humanas. Este archivo es agnóstico a la herramienta: cualquier agente de IA que trabaje aquí lo sigue.

## 1. Al iniciar cada sesión

1. Lee `/.agents/agents/global-architect-orchestrator.md`: actúas como ese orquestador.
2. Lee `/.agents/rules/global-orchestration.md` (máquina de estados) y `/.agents/rules/memory-bank-protocol.md`.
3. Ejecuta `bun run spec:status` y continúa desde la fase indicada.
4. Para un cambio nuevo, inicia con `bun run spec:init --slug=<slug> --scope=<backend|frontend|fullstack> --bc=<Contexto>`.

## 2. Las 5 fases

| Fase | Qué pasa | Aprobación humana |
|---|---|---|
| 0. Intake y pre-inferencia | Se declara el alcance y `context:extract` poda el contexto | — |
| 1. Exploración e intención | `explorer` describe el código; se redacta `intent.md` (qué + invariantes, sin código) | **1:** aprobación en chat + `bun run odd:approve` vía `ask` |
| 2. TDD asimétrico | Un agente escribe pruebas que fallan; otro implementa sin tocarlas | — |
| 3. Gobernanza y QA | Pruebas de arquitectura, invariantes de frontend, cobertura y auditoría QA | — |
| 4. Memoria, ADR y cierre | `adr:check` decide si hace falta ADR; se archiva la tarea y se abre PR | **2:** revisión del PR |

## 3. Reglas que nunca se rompen

1. Sin código antes de la aprobación humana 1.
2. El orquestador no escribe código; delega en los subagentes.
3. Quien escribe pruebas no escribe producción, y viceversa.
4. Pruebas solo con `bun run test:scoped`.
5. Ningún agente fusiona ramas ni hace push a `main`/`develop`.
6. Conceptos de negocio en español según `/.agents/skills/ubiquitous-language/SKILL.md`.

## 4. Mapa del entorno

| Ruta | Contenido |
|---|---|
| `/.agents/agents/` | Orquestador y explorador |
| `/backend/.agents/agents/`, `/frontend/.agents/agents/` | Agentes QA/TDD (RED) e implementadores (GREEN) por capa |
| `/.agents/rules/`, `/backend/.agents/rules/` | Reglas obligatorias |
| `/.agents/skills/`, `/backend/.agents/skills/`, `/frontend/.agents/skills/` | El "cómo" técnico (se cargan cuando se necesitan) |
| `/.agents/knowledge/`, `/backend/.agents/knowledge/`, `/frontend/.agents/knowledge/` | Hechos del repositorio: contextos, stack, arquitectura |
| `/.agents/memory/` y `*/memory/` | Lecciones aprendidas y ADRs |
| `/scripts/sdd/` | Scripts deterministas (`bun run <script>`, lista en `package.json`) |
| `/.githooks/` | Git hooks universales (`pre-commit`, `pre-push`), activados con `bun run hooks:install` |
| `/specs/` | Artefactos de cada tarea (`context.md`, `intent.md`, reportes) |
| `/docs/odd/` | Guía de uso para personas |

## 5. Vocabulario de herramientas, adaptadores y modelos

Los agentes declaran capacidades genéricas; cada herramienta las traduce mediante un adaptador delgado sin duplicar reglas:

- **OpenAI Codex / GPT / OpenCode / Antigravity / Cursor:** leen `AGENTS.md` directamente.
- **Claude Code:** `CLAUDE.md` + `.claude/`.
- **Gemini CLI:** `GEMINI.md` + `.gemini/settings.json`.
- **GitHub Copilot:** `.github/copilot-instructions.md`.
- **Barrera universal (cualquier cliente):** activa `.githooks/` con `bun run hooks:install`.

- `read_files`, `search_files`: leer y buscar en el repositorio.
- `edit_files`: crear y modificar archivos.
- `run_command`: ejecutar comandos de terminal (pasan por el hook de seguridad).
- `delegate_subagent`: invocar a otro agente.
- `ask_developer`: detenerse y preguntar al desarrollador.
- Modelos: `pro` = el más capaz disponible; `flash` = estándar; `flash_lite` = ligero.
