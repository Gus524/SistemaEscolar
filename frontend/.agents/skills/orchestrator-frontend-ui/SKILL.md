---
name: orchestrator-frontend-ui
description: Guía del orquestador para redactar intent.md y coordinar las fases ODD en tareas de frontend. Úsala cuando el alcance declarado sea frontend o fullstack.
---

# Orquestación de tareas de frontend

## Cuándo usar esta skill

- Cuando `spec:init` se ejecutó con `--scope=frontend` o `--scope=fullstack`.
- En la Fase 1, al redactar `intent.md` para un cambio de frontend.
- En la Fase 2, al delegar al agente QA/TDD (RED) y al implementador (GREEN) de frontend.

## Cómo usarla

### 1. `--bc` correcto

Usa el nombre de la carpeta de `core/services/<contexto>` o de la feature (p. ej. `horario`). `test:scoped --scope=frontend --bc=horario` limita las pruebas a archivos cuya ruta contiene ese nombre.

### 2. `intent.md` de frontend

Sigue el contrato de `/.agents/rules/global-orchestration.md`. Para frontend, además:
- En **Invariantes**, describe el comportamiento visible (qué ve y qué puede hacer el usuario) y el estado esperado de la facade.
- En **Contratos de frontera**, solo firmas de facades, APIs y endpoints consumidos.
- En **Skills aplicables**, casi siempre: `angular-signals-reactivity`, `frontend-ui-adapters`, `frontend-atomic-design`, `frontend-testing-strategy`, `ubiquitous-language`.

### 3. Delegación en Fase 2

1. `frontend-qa-expert` escribe las pruebas RED (`*.spec.ts`). No toca código de producción.
2. `frontend-component-implementer` implementa lo mínimo para ponerlas en verde. No toca pruebas.
