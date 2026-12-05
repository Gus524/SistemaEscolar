---
name: qa-coverage-enforcement
description: Reglas y comandos de la Fase 3 para exigir cobertura de pruebas sobre el código modificado y completar el reporte de QA. Úsala cuando ejecutes o audites la Fase 3 (Gobernanza y QA).
---

# Cobertura y reporte de QA (Fase 3)

## Cuándo usar esta skill

- En la Fase 3 del flujo ODD, al generar y completar `specs/<slug>/reports/qa-report.md`.
- Al interpretar el resultado de `bun run qa:coverage`.

## Cómo usarla

### 1. Qué se mide

`qa:coverage` ejecuta las pruebas con cobertura y calcula el **porcentaje de cobertura de las líneas de producción que la tarea agregó o modificó** (*diff coverage*, desde el commit base de la spec). No exige 80 % a todo el repositorio, cuya línea base es baja: exige que **lo que se toca quede probado**.

### 2. Protocolo

1. El orquestador ejecuta `bun run qa:init-report`. El script corre `qa:coverage`, las verificaciones deterministas y crea `qa-report.md` con los resultados automáticos y `status: PENDING`.
2. El agente QA completa la auditoría cualitativa (Lenguaje Ubicuo, encapsulación de agregados, handlers delgados, HTML semántico si aplica) y cambia `status` a `PASSED` o `FAILED`.
3. `bun run phase:advance --from=3 --to=4` solo avanza si el reporte dice `PASSED` y los resultados automáticos son verdes.

### 3. Interpretación

- **Código de salida 0:** cobertura de las líneas modificadas ≥ umbral (80 % por defecto) y pruebas en verde.
- **Código de salida 1:** alguna prueba falló o la cobertura quedó por debajo. La tarea regresa a la Fase 2 (GREEN) con la traza del error.
- **Sin líneas ejecutables modificadas:** el resultado es `N/A` y no bloquea.
