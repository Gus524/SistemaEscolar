# Entorno agéntico ODD del SistemaEscolar

MVP del proyecto de titulación *Gobernanza arquitectónica determinista en entornos de desarrollo asistidos por agentes de IA*. El entorno hace que un agente de IA (Claude Code) programe dentro de un carril con **controles que bloquean** y **dos aprobaciones humanas**, sobre el módulo de reinscripción.

## 1. Qué hay y dónde

| Pieza de la tesis | Implementación | Ubicación |
|---|---|---|
| Pre-inferencia (poda de contexto) | Grafo de dependencias por símbolos + PageRank personalizado con presupuesto de tokens | `bun run context:extract` |
| Orquestación asimétrica | Orquestador + explorer + agente QA/TDD (RED) + implementador (GREEN) | `.agents/`, `backend/.agents/`, `frontend/.agents/`, `.claude/agents/` |
| TDD con oráculos inmutables | Huella SHA-256 de las pruebas RED; el hook impide que el implementador las edite | `bun run tdd:red`, `bun run tdd:green`, `guard-edit` |
| Validación post-inferencia | NetArchTest (regla de dependencia, `IgnoreQueryFilters`), cobertura de las líneas modificadas, invariantes del frontend | `SistemaEscolar.ArchitectureTests`, `bun run qa:init-report` |
| Revisión humana 1 | `odd:approve` en terminal interactiva, ligado a la huella de `intent.md` | `bun run odd:approve` |
| Revisión humana 2 | PR revisado por una persona; los agentes no pueden fusionar | `.github/workflows/odd-ci.yml` + hook de comandos |
| Memoria y ADR | `adr:check` sobre el diff decide si hace falta ADR; `spec:archive` no cierra sin él | `.agents/memory/` |
| Evidencia | Telemetría de acciones y bloqueos por tarea | `.sdd/telemetry.jsonl`, `bun run odd:report` |

## 2. Requisitos

- [Bun](https://bun.sh) ≥ 1.3, .NET SDK 8, Git.
- Claude Code (CLI o app de escritorio).
- Para correr la app completa: Docker (MySQL) — no hace falta para el flujo ODD.

```bash
bun install
bun run check:env
```

## 3. Verificar que el entorno está sano

```bash
bun run lint:agents
bun run spec:status
bun run adr:check
bun run test:governance
bun run test:scoped --type=architecture
```

Resultado esperado: linter ✅, `NO_ACTIVE_SPEC`, dictamen de `adr:check` impreso, todas las pruebas en verde.

## 4. Usarlo con Claude Code

1. Abre Claude Code en la raíz del repositorio y **acepta el aviso de confianza de la carpeta** (sin eso los hooks del proyecto no se cargan).
2. `/odd-nueva <descripción del cambio>` → el orquestador abre la tarea, poda el contexto, explora y redacta `intent.md`.
3. Lee `specs/<slug>/intent.md`. Si estás de acuerdo, **en tu propia terminal**: `bun run odd:approve` y escribe `apruebo`.
4. Dile al agente que continúe. `/odd-tdd` → pruebas RED, implementación GREEN, commits.
5. `/odd-qa` → verificaciones automáticas y auditoría QA.
6. `/odd-cerrar` → ADR si hace falta, archivo de la tarea y, si lo pides, push y PR.
7. Revisas y apruebas el PR en GitHub. Nadie más puede fusionar.

En cualquier momento: `/odd-estado` o `bun run spec:status`. Evidencia de la tarea: `bun run odd:report`.

## 5. Qué bloquea el entorno (aunque el agente lo intente)

| Intento | Quién lo frena |
|---|---|
| Escribir código antes de aprobar `intent.md` | `guard-edit` (fases 0–1) |
| El orquestador programa en vez de delegar | `guard-edit` |
| El implementador edita una prueba RED | `guard-edit` + huellas en `tdd:green` y Fase 3 |
| Implementar antes de registrar RED | `guard-edit` |
| Autoaprobar `intent.md` | Hook de comandos + `odd:approve` exige TTY |
| Cambiar `intent.md` después de aprobado | Huella SHA-256 en `phase:advance` |
| `dotnet test`/`ng test` sin acotar | Hook de comandos |
| `git merge`, `gh pr merge`, push a `main`/`develop`, push forzado | Hook de comandos + `permissions.deny` |
| Editar `.sdd/`, `.claude/`, `scripts/sdd/`, pruebas de arquitectura | `guard-edit` + hook de comandos |
| Controller que usa `DbContext` / `IgnoreQueryFilters()` | `SistemaEscolar.ArchitectureTests` |
| Cerrar sin ADR un cambio estructural | `spec:archive` |
| Saltar fases | `phase:advance` |

## 6. Cambiar la gobernanza

Los archivos de control (`.claude/`, `scripts/sdd/`, `scripts/agent-lint/`, `.agents/hooks.json`, `SistemaEscolar.ArchitectureTests/`, `.github/workflows/`) no los puede editar un agente. Para mantenerlos con ayuda de Claude Code, inicia la sesión con:

```bash
ODD_GOVERNANCE_MAINTENANCE=1 claude
```

Todo cambio de gobernanza dispara `ADR_REQUIRED` en `adr:check`.

## 7. Diferencias con `ODD_AGENTIC_ARCHITECTURE_MVP.md`

1. **Claude Code:** se agregó la capa `.claude/` (el formato original no lo reconoce Claude Code); `AGENTS.md` y `.agents/` siguen siendo la fuente única.
2. **Stack real:** .NET 8, EF Core 9 + Pomelo MySQL, Angular 20 (no .NET 10 / EF 10 / Angular 18).
3. **Misión Piloto #1:** `Domain` no depende de `Application` (lo comprueban las pruebas de arquitectura), así que la misión es el bug de cupo nulo de reinscripción. Ver [MISION_PILOTO_Y_DEMO.md](MISION_PILOTO_Y_DEMO.md).
4. **Pre-inferencia:** ya hace grafo + PageRank (el doc lo dejaba para después); el parser es por expresiones regulares y puede cambiarse por Tree-sitter sin tocar la interfaz.
5. **Controles extra:** `guard-edit`, `odd:approve` con TTY, `tdd:red/green`, NetArchTest, telemetría y CI.
6. **Scripts eliminados** (no aplican a ODD): chunks, manifiestos, stash, `verify-ddl`, `db:sync`.

## 8. Limitaciones conocidas

- Los hooks de terminal son heurísticos; las compuertas finales (huellas, pruebas, CI, revisión humana) no dependen de ellos.
- La suite unitaria del frontend no compila hoy (14 de 30 specs sin `import { describe, it, expect } from 'vitest'`). El CI solo construye el frontend.
- Sin aislamiento multi-tenant implementado todavía (ver `.agents/knowledge/active-tenants.md`).
