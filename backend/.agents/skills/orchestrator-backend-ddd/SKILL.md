---
name: orchestrator-backend-ddd
description: Guía del orquestador para redactar intent.md y coordinar las fases ODD en tareas de backend. Úsala cuando el alcance declarado sea backend o fullstack.
---

# Orquestación de tareas de backend

## Cuándo usar esta skill

- Cuando `spec:init` se ejecutó con `--scope=backend` o `--scope=fullstack`.
- En la Fase 1, al redactar `intent.md` para un cambio de backend.
- En la Fase 2, al delegar al agente QA/TDD (RED) y al implementador (GREEN).

## Cómo usarla

### 1. `--bc` correcto

El contexto sale de `/.agents/knowledge/bounded-context-map.md` (p. ej. `Reinscripcion`). Regístralo en `spec:init --bc=<Contexto>`: lo usan `test:scoped` y las compuertas de fase.

### 2. `intent.md` de backend

Sigue el contrato de `/.agents/rules/global-orchestration.md`. Para backend, además:
- En **Invariantes**, di en qué agregado vive cada regla (p. ej. "`Inscripcion` rechaza un `GrupoHorario` con `Disponibles` nulo o < 1").
- En **Contratos de frontera**, solo firmas: `public void VerificarCupoDisponible()`, nunca cuerpos.
- En **Skills aplicables**, para backend casi siempre: `ddd-technical-patterns`, `cqrs-application-handlers`, `hexagonal-clean-architecture`, `dotnet-testing-strategy`, `ubiquitous-language`.

### 3. Delegación en Fase 2

1. `domain-quality-testing-expert` escribe las pruebas RED a partir de las invariantes. No toca código de producción.
2. `tactical-ddd-modeler` implementa lo mínimo para ponerlas en verde. No toca pruebas.
3. El orquestador no escribe código ni pruebas.
