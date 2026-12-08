# ADR-001: Adopción del entorno agéntico ODD con controles deterministas

- **Fecha:** 2026-12-05
- **Estado:** Aceptado

## Contexto

El proyecto de titulación "Gobernanza arquitectónica determinista en entornos de desarrollo asistidos por agentes de IA" necesita un MVP funcional sobre el SistemaEscolar (módulo de reinscripción). La rama `chore/SEP-78` trajo un entorno portable de otro proyecto del equipo con un flujo SDD de 9 fases y el documento `ODD_AGENTIC_ARCHITECTURE_MVP.md` con las instrucciones para adaptarlo.

Al revisar el repositorio se encontró que:
- El stack real es .NET 8, EF Core 9 + Pomelo MySQL y Angular 20; no .NET 10 / EF Core 10 / Angular 18 como asumen el protocolo y el documento.
- `Domain` no depende de `Application`: la "fuga" prevista para la Misión Piloto #1 no existe.
- No hay aislamiento multi-tenant implementado.
- Los agentes y el hook del entorno portable usan un formato que Claude Code (la herramienta elegida por el equipo) no reconoce.
- Casi todos los controles del entorno portable eran instrucciones en lenguaje natural, sin bloqueo real.

## Decisión

1. **Flujo ODD de 5 fases** (0 a 4) con compuertas en `scripts/sdd/` y dos aprobaciones humanas.
2. **Fuente única agnóstica** (`AGENTS.md` + `.agents/`) con **adaptadores delgados por cliente** (`CLAUDE.md`/`.claude/`, `GEMINI.md`/`.gemini/`, `.github/copilot-instructions.md`) y **Git hooks universales** (`.githooks/` activados con `bun run hooks:install`) para garantizar bloqueos deterministas incluso en herramientas sin hooks `PreToolUse` (como Codex/GPT o GitHub Copilot).
3. **Controles deterministas que bloquean**, no solo instrucciones:
   - hooks `PreToolUse` / `BeforeTool` agnósticos para comandos (`pre-tool-command-check`) y ediciones (`guard-edit`, por fase y por subagente);
   - Git hooks universales (`pre-commit` y `pre-push` vía `git-guard.ts`) que validan fase, oráculos RED, archivos protegidos y ramas protegidas independientemente del IDE o modelo;
   - huellas SHA-256 de `intent.md` (aprobación humana 1 en el chat mediante stop + confirmación `ask` nativa del CLI sobre `odd:approve` sin encadenar) y de las pruebas RED (oráculos inmutables);
   - pruebas de arquitectura con NetArchTest (`SistemaEscolar.ArchitectureTests`);
   - `adr:check` + `spec:archive` para exigir ADR ante impacto arquitectónico;
   - CI en GitHub Actions y revisión humana del PR.
4. **Pre-inferencia** con grafo de dependencias por símbolos y PageRank personalizado; Tree-sitter queda como mejora posterior sin cambiar la interfaz.
5. **Se mantiene el stack real** (.NET 8, EF Core 9). El filtro de tenant usará `HasQueryFilter` clásico cuando se implemente; los *Named Query Filters* requieren migrar a EF Core 10 con su propio ADR.
6. **Misión piloto redefinida:** validación de cupo nulo en reinscripción (regla hoy en el handler; con `Disponibles` nulo la inscripción pasa).

## Consecuencias

- **Positivas:** las reglas críticas se cumplen aunque el modelo no obedezca; queda evidencia (telemetría, huellas, reportes QA) para el capítulo experimental; el entorno sigue siendo usable por otras herramientas vía `AGENTS.md`.
- **Negativas / deuda aceptada:**
  - Los hooks de terminal son heurísticos: un agente que ofusque un comando podría evadirlos; por eso las compuertas finales (huellas, pruebas, CI, revisión humana) no dependen de ellos.
  - Cambiar la gobernanza requiere `ODD_GOVERNANCE_MAINTENANCE=1` (al commitear o al iniciar sesión de mantenimiento), o editarla fuera de los agentes.
  - La suite unitaria del frontend no compila hoy (14 de 30 specs sin imports de Vitest); el CI solo construye el frontend y las tareas TDD de frontend quedan bloqueadas hasta corregirla.
  - La cobertura se exige sobre las líneas modificadas por la tarea (80 %), no sobre todo el repositorio, cuya línea base es baja.
