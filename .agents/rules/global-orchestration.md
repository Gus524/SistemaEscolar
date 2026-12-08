---
scope: root
description: Máquina de estados ODD (fases 0 a 4), contrato de intent.md, compuertas deterministas y puntos de aprobación humana.
---

# Gobernanza del flujo ODD (Organic Driven Development)

Fuente única de verdad del flujo. Toda transición de fase se hace con `bun run phase:advance --from=N --to=N+1`; el script verifica la compuerta y se niega si no se cumple.

## 1. Invariantes globales

1. **Sin código antes de la aprobación humana 1.** En las fases 0 y 1 solo se escriben archivos dentro de `specs/<slug>/`.
2. **El orquestador no escribe código ni pruebas.** Delega en los subagentes de la Fase 2.
3. **TDD asimétrico:** quien escribe las pruebas no escribe producción, y quien escribe producción no toca pruebas (`/.agents/rules/strict-tdd-chunk-execution.md`).
4. **Pruebas solo con el script acotado:** `bun run test:scoped --bc=<Contexto> [--scope=frontend]`. El hook de seguridad bloquea `dotnet test`, `ng test`, `npm test` y `bun test` directos.
5. **Sin fusiones automáticas:** ningún agente ejecuta `git merge`, `gh pr merge`, `git push --force` ni push directo a `main` o `develop`. La integración la aprueba una persona en el Pull Request.
6. **Corrección del desarrollador = lección primero:** ver `/.agents/rules/memory-bank-protocol.md`.

## 2. Máquina de estados

| Fase | Nombre | Quién trabaja | Comandos | Compuerta para avanzar |
|---|---|---|---|---|
| **0** | Intake y pre-inferencia | Orquestador | `bun run spec:init --slug=<slug> --scope=<backend\|frontend\|fullstack> --bc=<Contexto>`<br>`bun run context:extract --target=<archivo semilla> --budget=<tokens> --write` | Existe `specs/<slug>/context.md` |
| **1** | Exploración e intención | `explorer` (solo lectura) → orquestador | `bun run verify:artifact explorer`<br>`bun run verify:artifact intent` | `explorer-report.md` válido, `intent.md` válido y **aprobación humana 1** |
| **2** | TDD asimétrico (RED → GREEN) | Agente QA/TDD → agente implementador | `bun run tdd:red`<br>`bun run tdd:green`<br>`bun run commit:task --msg="..." <archivos>` | Pruebas RED registradas, ahora en verde y sin modificar |
| **3** | Gobernanza y QA | Orquestador → agente QA | `bun run qa:init-report` | `qa-report.md` con `status: PASSED` y verificaciones automáticas en verde |
| **4** | Memoria, ADR y cierre | Orquestador → desarrollador | `bun run adr:check`<br>`bun run spec:archive` | ADR presente si `adr:check` lo exige; PR revisado por una persona (**aprobación humana 2**) |

### Retrocesos

Si una compuerta falla, la fase no avanza. Para volver a una fase anterior (p. ej. de 3 a 2 porque QA rechazó): `bun run phase:advance --from=3 --to=2 --reason="<motivo>"`. Nunca se salta hacia adelante.

## 3. Aprobación humana 1 (fin de Fase 1)

1. El orquestador muestra al desarrollador el `intent.md` completo y se detiene esperando su confirmación en el chat.
2. Una vez que el desarrollador aprueba en el chat, el orquestador ejecuta `bun run odd:approve` como comando aislado (confirmado mediante el prompt `ask` nativo del cliente CLI; no usar *Always allow* para este comando). El script guarda la huella SHA-256 de `intent.md`.
3. El orquestador ejecuta `bun run phase:advance --from=1 --to=2`. Si `intent.md` cambió después de aprobarse, la compuerta lo rechaza y hay que aprobar de nuevo.
4. Encadenar `odd:approve` con otros comandos está bloqueado por el hook de seguridad.

## 4. Contrato de `intent.md` (Skill-First)

`intent.md` define **qué** debe cumplirse y **qué invariantes** se protegen. El **cómo** está en las Skills. `bun run verify:artifact intent` valida:

```markdown
# Intent: <slug>

## 1. Objetivo y Alcance
2–4 líneas en Lenguaje Ubicuo + lista de archivos o módulos impactados.

## 2. Invariantes y Reglas de Negocio
- Precondiciones, postcondiciones y casos borde (base de las pruebas RED).

## 3. Contratos de Frontera (opcional)
Solo firmas: comandos, queries, endpoints o métodos públicos nuevos. Nunca cuerpos.

## 4. Skills Aplicables
- `ddd-technical-patterns`, `dotnet-testing-strategy`, …

## 5. Criterios de Aceptación
- [ ] Condiciones binarias verificables por `test:scoped` y la Fase 3.
```

Rechazos automáticos: falta una sección obligatoria (1, 2, 4, 5), no se referencia ninguna skill existente, no hay criterios con `- [ ]`, o hay un bloque de código de más de 15 líneas o con lógica de implementación (`if`, `return`, `foreach`, `await`, …).

## 5. Artefactos de una tarea

```
specs/<slug>/
├── context.md            ← Fase 0: archivos seleccionados por grafo + PageRank
├── explorer-report.md    ← Fase 1: reporte del explorer (SUMMARY / TELEMETRY / DETAIL)
├── intent.md             ← Fase 1: intención aprobada
└── reports/qa-report.md  ← Fase 3: verificaciones automáticas + auditoría QA
```

Al cerrar, `spec:archive` mueve la carpeta a `specs/archive/AAAA-MM-DD-<slug>/` y limpia `.sdd/active_spec.json`.
