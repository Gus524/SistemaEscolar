---
name: subagent-claim-check-protocol
description: Formato obligatorio de la respuesta final de todo subagente al orquestador (claim-check) y regla de cero conversación.
domain: cross-cutting
---

# Respuesta de los subagentes (claim-check)

Los subagentes devuelven al orquestador una respuesta corta y estructurada. El detalle va en archivos, no en la conversación: así se protege el presupuesto de tokens del orquestador.

## Esquema

La respuesta final es **solo** este bloque (máximo 150 tokens sin contar la lista de archivos):

```text
===CLAIM_CHECK_START===
status: "SUCCESS" | "FAILURE"
summary: "<una oración en texto plano>"
artifact_path: "<ruta/relativa/al/artefacto.md>" | "N/A"
artifact_type: "explorer" | "tests" | "code" | "qa" | "N/A"
files_changed: "<ruta1>, <ruta2>, ..." | "N/A"
===CLAIM_CHECK_END===
```

## Campos

- **status:** `SUCCESS` si el objetivo se cumplió; `FAILURE` si una invariante, una prueba o un error lo impidió.
- **summary:** texto plano, sin markdown, máximo 100 caracteres. En `FAILURE` di qué lo bloqueó.
- **artifact_path / artifact_type:** artefacto escrito o devuelto (reporte del explorer, reporte QA). `N/A` si no hubo.
- **files_changed:** archivos creados o modificados, en rutas relativas a la raíz. El orquestador los pasa a `bun run commit:task`.

## Excepción: explorer

El `explorer` es de solo lectura: antes del bloque incluye su reporte completo (`## SUMMARY`, `## TELEMETRY`, `## DETAIL`) para que el orquestador lo guarde en `specs/<slug>/explorer-report.md`.

## Cero conversación

Nada de saludos, explicaciones ni texto fuera del formato. El orquestador extrae el bloque de forma determinista.
