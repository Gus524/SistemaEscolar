# Instrucciones de gobernanza ODD (GitHub Copilot / GPT)

Sigue obligatoriamente `AGENTS.md` como fuente única de verdad de este repositorio.

## Arranque obligatorio

1. Lee `AGENTS.md`, `/.agents/agents/global-architect-orchestrator.md` y `/.agents/rules/global-orchestration.md`.
2. Consulta el estado actual con `bun run spec:status` antes de proponer o editar código.
3. No escribas código de aplicación antes de mostrar `intent.md`, recibir confirmación humana en el chat y sellar Fase 1 con `bun run odd:approve` (vía `ask`).
4. Ejecuta pruebas únicamente mediante `bun run test:scoped`.
5. No modifiques archivos de gobernanza (`.agents/`, `.claude/`, `.gemini/`, `.githooks/`, `scripts/sdd/`, `SistemaEscolar.ArchitectureTests/`) ni hagas push a `main`/`develop`.
6. Los Git hooks instalados con `bun run hooks:install` validan automáticamente fase, oráculos RED y ramas protegidas al hacer commit o push.
