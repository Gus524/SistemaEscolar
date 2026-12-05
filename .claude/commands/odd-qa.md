---
description: Ejecuta la Fase 3 (gobernanza y QA) de la tarea ODD activa.
---

Fase 3:

1. `bun run qa:init-report`. Si alguna verificación automática falla, retrocede con `bun run phase:advance --from=3 --to=2 --reason="<motivo>"` y vuelve a GREEN con la traza.
2. Delega la auditoría cualitativa al agente QA del alcance con la ruta de `specs/<slug>/reports/qa-report.md`.
3. Si el reporte queda en `status: FAILED`, retrocede a la Fase 2 con el motivo. Si queda en `PASSED`, ejecuta `bun run phase:advance --from=3 --to=4`.
