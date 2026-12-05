---
name: memory-bank-protocol
description: Protocolo de memoria viva (lecciones aprendidas) y su relación con los ADR decididos por adr:check.
domain: cross-cutting
---

# Protocolo de memoria viva

El orquestador mantiene un banco de lecciones para no repetir anti-patrones, y un registro de decisiones (ADR) para los cambios con impacto arquitectónico.

## 1. Lectura al iniciar

Antes de la Fase 1, lee las memorias del alcance declarado:
- Siempre: `/.agents/memory/global-lessons-learned.md`.
- `backend` o `fullstack`: `/backend/.agents/memory/design-implementation-lessons.md` y `/backend/.agents/memory/qa-testing-lessons.md`.
- `frontend` o `fullstack`: `/frontend/.agents/memory/design-implementation-lessons.md` y `/frontend/.agents/memory/qa-testing-lessons.md`.
- Si el cambio toca algo ya decidido: `bun run search:adr "<palabra clave>"`.

## 2. Correcciones del desarrollador (lección primero)

Cuando el desarrollador corrige una decisión, señala un salto de fase o un anti-patrón, **la primera acción del turno es registrar la lección**, antes de editar código o avanzar de fase.

Destino según el tipo de corrección (no preguntes al desarrollador):
1. **Flujo ODD** (fases, compuertas, delegación): `/.agents/memory/global-lessons-learned.md`. Nunca lecciones de lenguaje o dominio aquí.
2. **Backend:** diseño o código → `/backend/.agents/memory/design-implementation-lessons.md`; pruebas → `/backend/.agents/memory/qa-testing-lessons.md`.
3. **Frontend:** diseño o código → `/frontend/.agents/memory/design-implementation-lessons.md`; pruebas → `/frontend/.agents/memory/qa-testing-lessons.md`.

Formato (agregar al final, breve):

```markdown
### Lección: <título corto>
- **Contexto**: <componente o capa>
- **Anti-patrón**: <conducta incorrecta concreta>
- **Corrección**: <conducta obligatoria>
```

Después avisa: "Registré esta lección en `<archivo>`."

## 3. Escalamiento

1. **Nivel 1 – Lección:** primera vez.
2. **Nivel 2 – Skill:** si un agente repite una lección existente, propón convertirla en skill y espera aprobación.
3. **Nivel 3 – Regla:** si se repite pese a la skill, propón una regla en `rules/` y espera aprobación.

## 4. ADR (Fase 4)

La necesidad de ADR **no la decide el agente**: la decide `bun run adr:check` sobre el diff de la tarea.
- `ADR_REQUIRED`: crea `/.agents/memory/adrs/ADR-<NNN>-<slug>.md` con el formato de `/.agents/memory/adrs/README.md`, valídalo con `bun run verify:artifact <ruta> adr` y agrégalo al índice. `spec:archive` no cierra la tarea sin él (o sin `--no-adr-reason` aprobado por una persona).
- `ADR_OPTIONAL`: solo registra lecciones si hubo hallazgos.
