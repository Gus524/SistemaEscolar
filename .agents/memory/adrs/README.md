# Índice de Architecture Decision Records (ADR)

Registros inmutables de decisiones arquitectónicas del SistemaEscolar. Cada ADR nuevo se agrega aquí con una línea.

`bun run adr:check` decide si un cambio exige ADR. Si lo exige, `bun run spec:archive` no cierra la tarea hasta que haya un ADR nuevo o actualizado en esta carpeta y referenciado en este índice (o una justificación humana con `--no-adr-reason`).

## Formato obligatorio

Archivo `ADR-XXX-<slug-corto>.md` con estas secciones (las valida `bun run verify:artifact <ruta> adr`):

```markdown
# ADR-XXX: <Título>
- **Fecha:** AAAA-MM-DD
- **Estado:** Aceptado | Reemplazado por ADR-YYY

## Contexto
## Decisión
## Consecuencias
```

## Índice

- [ADR-001](ADR-001-adopcion-entorno-odd.md): Adopción del entorno agéntico ODD con controles deterministas
