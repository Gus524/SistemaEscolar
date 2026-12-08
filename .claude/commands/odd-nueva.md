---
description: Inicia una tarea ODD (Fases 0 y 1) y se detiene en la aprobación humana 1.
argument-hint: <descripción del cambio>
---

Nueva tarea ODD: $ARGUMENTS

Sigue `/.agents/rules/global-orchestration.md` como orquestador:

1. `bun run spec:status`. Si hay una spec activa, informa su fase y no abras otra.
2. Propón un slug en kebab-case, el alcance (backend, frontend o fullstack) y el contexto (`/.agents/knowledge/bounded-context-map.md`). Si alguno no es obvio, pregúntalo.
3. `bun run spec:init --slug=<slug> --scope=<alcance> --bc=<Contexto>`.
4. Elige los archivos semilla y ejecuta `bun run context:extract --target=<archivo> --budget=8000 --write`; luego `bun run phase:advance --from=0 --to=1`.
5. Delega al subagente `explorer` con la lista de `context.md`. Guarda su reporte en `specs/<slug>/explorer-report.md` y valida con `bun run verify:artifact explorer`.
6. Redacta `specs/<slug>/intent.md` (contrato de la sección 4 de la regla) y valida con `bun run verify:artifact intent`.
7. Muestra el intent completo y **detente aquí** esperando la aprobación del desarrollador en el chat (solo tras su confirmación ejecutarás `bun run odd:approve` con el prompt `ask`).
