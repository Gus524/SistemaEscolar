---
name: strict-tdd-chunk-execution
description: TDD asimétrico obligatorio de la Fase 2 (RED → GREEN) con oráculos de prueba inmutables.
domain: cross-cutting
---

# TDD asimétrico (Fase 2)

La Fase 2 separa a quien define el comportamiento (pruebas) de quien lo implementa (producción). Así se evita el sesgo de autovalidación: el implementador no puede "arreglar" una prueba para que pase.

## 1. Roles

| Paso | Agente backend | Agente frontend | Puede escribir | No puede escribir |
|---|---|---|---|---|
| **RED** | `domain-quality-testing-expert` | `frontend-qa-expert` | Archivos de prueba (`SistemaEscolar.*Tests/**`, `*.spec.ts`) | Código de producción |
| **GREEN** | `tactical-ddd-modeler` | `frontend-component-implementer` | Código de producción | Archivos de prueba |

## 2. Paso RED

1. El agente QA/TDD lee `intent.md` (secciones 2 y 5) y las skills de pruebas.
2. Escribe **una prueba por invariante y por criterio de aceptación**, incluyendo casos borde.
3. Las pruebas deben **fallar por la razón esperada**: la regla no se cumple, o usan una firma nueva declarada en la sección 3 de `intent.md` que aún no existe.
4. El orquestador ejecuta `bun run tdd:red`: corre `test:scoped`, exige que falle y guarda la huella SHA-256 de cada archivo de prueba modificado. Desde ese momento esas pruebas son **oráculos inmutables**.
5. Commit: `bun run commit:task --msg="test(<contexto>): RED <descripción>" <archivos de prueba>`.

## 3. Paso GREEN

1. El implementador lee `intent.md`, las pruebas RED (solo lectura) y las skills de arquitectura.
2. Escribe el **mínimo código** que pone las pruebas en verde (KISS/YAGNI), respetando las skills.
3. El orquestador ejecuta `bun run tdd:green`: corre `test:scoped`, exige que pase y verifica que las huellas de los oráculos no cambiaron.
4. Commit: `bun run commit:task --msg="feat|fix(<contexto>): <descripción>" <archivos de producción>`.

## 4. Auditoría QA (Fase 3)

El mismo agente QA/TDD del alcance:
1. Abre `specs/<slug>/reports/qa-report.md` (lo crea `bun run qa:init-report`) y revisa los resultados automáticos.
2. Audita el diff de la tarea con los puntos de su capa (los lista su definición de agente).
3. Cambia cada `[PENDIENTE]` por `[PASSED]`, `[FAILED]` o `[N/A]` con una nota breve y pone `status: PASSED` o `status: FAILED`.
4. Emite el claim-check con `artifact_type: "qa"` y la ruta del reporte.

## 5. Si una prueba RED está mal

El implementador **no la toca**. Reporta `status: FAILURE` explicando por qué la prueba contradice `intent.md`. El orquestador retrocede a RED (el agente QA/TDD corrige la prueba y se vuelve a ejecutar `tdd:red`) o, si el problema es la intención, a la Fase 1.

## 6. Ejecución de pruebas

Exclusivamente con:

```bash
bun run test:scoped --bc=<Contexto> --scope=<backend|frontend>
```
