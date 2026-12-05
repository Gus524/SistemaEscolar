---
description: Ejecuta la Fase 4 (memoria, ADR y cierre) de la tarea ODD activa.
---

Fase 4 según `/.agents/rules/memory-bank-protocol.md`:

1. `bun run adr:check`. Si el dictamen es `ADR_REQUIRED`, redacta el ADR en `.agents/memory/adrs/`, agrégalo al índice y valídalo con `bun run verify:artifact <ruta> adr`.
2. Registra lecciones aprendidas si hubo correcciones o hallazgos.
3. `bun run spec:archive`.
4. Commit de los artefactos de cierre (la spec ya no está activa): `git add specs/archive .agents/memory backend/.agents/memory frontend/.agents/memory` y `git commit -m "docs(odd): cierre de <slug>"`.
5. Pregunta al desarrollador si quiere que hagas push de la rama y abras el PR. **Nunca fusionas**: la aprobación humana 2 es la revisión del PR.
