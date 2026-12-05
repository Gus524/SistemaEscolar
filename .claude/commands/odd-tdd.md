---
description: Ejecuta la Fase 2 (TDD asimétrico RED → GREEN) de la tarea ODD activa.
---

Fase 2 según `/.agents/rules/strict-tdd-chunk-execution.md`:

1. Comprueba con `bun run spec:status` que la tarea está en la Fase 2.
2. **RED:** delega al agente QA/TDD del alcance (`domain-quality-testing-expert` o `frontend-qa-expert`) con las rutas de `intent.md` y `context.md`.
3. `bun run tdd:red`. Si falla, devuelve la traza al agente QA/TDD.
4. Commit de las pruebas: `bun run commit:task --msg="test(<contexto>): RED <resumen>" <archivos de prueba>`.
5. **GREEN:** delega al implementador del alcance (`tactical-ddd-modeler` o `frontend-component-implementer`) con `intent.md`, `context.md` y las rutas de las pruebas RED.
6. `bun run tdd:green`. Si falla, devuelve la traza al implementador; nunca corrijas tú el código ni las pruebas.
7. Commit de la producción: `bun run commit:task --msg="fix|feat(<contexto>): <resumen>" <archivos>`.
8. `bun run phase:advance --from=2 --to=3`.
