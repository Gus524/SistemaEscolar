# Entorno agéntico ODD del SistemaEscolar

MVP del proyecto de titulación *Gobernanza arquitectónica determinista en entornos de desarrollo asistidos por agentes de IA*. El entorno hace que cualquier agente de IA (**Claude, GPT/Codex/Copilot, Gemini, Cursor u OpenCode**) programe dentro de un carril con **controles que bloquean** y **dos aprobaciones humanas**, sobre el módulo de reinscripción.

## 1. Qué hay y dónde

| Pieza de la tesis | Implementación | Ubicación |
|---|---|---|
| Pre-inferencia (poda de contexto) | Grafo de dependencias por símbolos + PageRank personalizado con presupuesto de tokens | `bun run context:extract` |
| Orquestación asimétrica | Orquestador + explorer + agente QA/TDD (RED) + implementador (GREEN) | `.agents/`, `backend/.agents/`, `frontend/.agents/` (+ adaptadores `.claude/`, `.gemini/`, `.github/copilot-instructions.md`) |
| TDD con oráculos inmutables | Huella SHA-256 de las pruebas RED; `guard-edit` y `.githooks/pre-commit` impiden que el implementador las edite | `bun run tdd:red`, `bun run tdd:green`, `guard-edit`, `.githooks/` |
| Validación post-inferencia | NetArchTest (regla de dependencia, `IgnoreQueryFilters`), cobertura de las líneas modificadas, invariantes del frontend | `SistemaEscolar.ArchitectureTests`, `bun run qa:init-report` |
| Revisión humana 1 | Stop en el chat + `odd:approve` confirmado vía `ask` nativo del cliente, ligado a la huella SHA-256 de `intent.md` | `bun run odd:approve` |
| Revisión humana 2 | PR revisado por una persona; los agentes no pueden fusionar | `.github/workflows/odd-ci.yml` + hook de comandos |
| Memoria y ADR | `adr:check` sobre el diff decide si hace falta ADR; `spec:archive` no cierra sin él | `.agents/memory/` |
| Evidencia | Telemetría de acciones y bloqueos por tarea | `.sdd/telemetry.jsonl`, `bun run odd:report` |

## 2. Requisitos

- [Bun](https://bun.sh) ≥ 1.3, .NET SDK 8, Git.
- Cualquier cliente de agente compatible con `AGENTS.md`: **Gemini CLI / Antigravity**, **GPT (Codex CLI / GitHub Copilot)**, **Claude Code**, **OpenCode** o **Cursor**.
- Para correr la app completa: Docker (MySQL) — no hace falta para el flujo ODD.

```bash
bun install
bun run hooks:install   # Activa .githooks/ (barrera universal para cualquier agente)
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

## 4. Usarlo con cualquier agente (agnóstico)

El núcleo de gobernanza vive en `AGENTS.md` + `scripts/sdd/` + `.githooks/`. Cada cliente usa solo un adaptador delgado:

| Cliente | Entrada que lee | Hooks en tiempo real | Barrera universal |
|---|---|---|---|
| **Gemini CLI / Antigravity** | `GEMINI.md` / `AGENTS.md` | `.gemini/settings.json` (`BeforeTool` / `AfterTool`) | `.githooks/` + CLI + CI |
| **GPT (Codex / OpenCode / Cursor)** | `AGENTS.md` | `.agents/hooks.json` (si el cliente soporta hooks) | `.githooks/` + CLI + CI |
| **GitHub Copilot** | `.github/copilot-instructions.md` | — | `.githooks/` + CLI + CI |
| **Claude Code** | `CLAUDE.md` | `.claude/settings.json` (`PreToolUse` / `PostToolUse`) | `.githooks/` + CLI + CI |

### Flujo de trabajo (igual en cualquier herramienta)

1. Instala los Git hooks una vez por clon: `bun run hooks:install`.
2. Abre tu agente en la raíz del repositorio (en Claude Code o Gemini CLI, acepta la confianza de la carpeta para activar los hooks locales).
3. Pide iniciar una tarea siguiendo `AGENTS.md` (o `/odd-nueva <descripción>` en Claude Code) → el orquestador ejecuta `spec:init`, `context:extract`, explora y redacta `specs/<slug>/intent.md`.
4. Revisa `specs/<slug>/intent.md` directamente en el chat y responde que apruebas; el agente ejecutará `bun run odd:approve` (confirma el prompt `ask` nativo de tu CLI; evita marcar *Always allow* para ese comando) y avanzará a Fase 2.
5. Dile al agente que continúe a Fase 2 (TDD RED → `tdd:red` → GREEN → `tdd:green`, o `/odd-tdd` en Claude Code).
6. Fase 3: verificaciones automáticas, cobertura y auditoría QA (`/odd-qa` en Claude Code).
7. Fase 4: `adr:check`, `spec:archive` y, si lo pides, push y PR (`/odd-cerrar` en Claude Code).
8. Revisas y apruebas el PR en GitHub. Nadie más puede fusionar.

En cualquier momento: `bun run spec:status` (o `/odd-estado`). Evidencia de la tarea: `bun run odd:report`.

## 5. Qué bloquea el entorno (aunque el agente lo intente)

| Intento | Quién lo frena |
|---|---|
| Escribir o commitear código antes de aprobar `intent.md` | `guard-edit` + `.githooks/pre-commit` (fases 0–1) |
| El orquestador programa en vez de delegar | `guard-edit` |
| El implementador edita una prueba RED | `guard-edit` + `.githooks/pre-commit` + huellas en `tdd:green` y Fase 3 |
| Implementar antes de registrar RED | `guard-edit` + `.githooks/pre-commit` |
| Autoaprobar `intent.md` sin confirmación | Hook de comandos agnóstico devuelve `ask` (para Claude Code, Gemini CLI y formato `toolCall`) y bloquea encadenar o envolver `odd:approve` |
| Cambiar `intent.md` después de aprobado | Huella SHA-256 en `phase:advance` |
| `dotnet test`/`ng test` sin acotar | Hook de comandos |
| `git merge`, `gh pr merge`, push a `main`/`develop`, push forzado | Hook de comandos + `.githooks/pre-push` + `permissions.deny` |
| Editar `.sdd/`, `.claude/`, `.gemini/`, `.githooks/`, `scripts/sdd/`, pruebas de arquitectura | `guard-edit` + `.githooks/pre-commit` + hook de comandos |
| Controller que usa `DbContext` / `IgnoreQueryFilters()` | `SistemaEscolar.ArchitectureTests` |
| Cerrar sin ADR un cambio estructural | `spec:archive` |
| Saltar fases | `phase:advance` |

## 6. Cambiar la gobernanza

Los archivos de control (`.claude/`, `CLAUDE.md`, `.gemini/`, `GEMINI.md`, `.githooks/`, `.github/copilot-instructions.md`, `scripts/sdd/`, `scripts/agent-lint/`, `.agents/hooks.json`, `SistemaEscolar.ArchitectureTests/`, `.github/workflows/`) no los puede editar ni commitear un agente. Para mantenerlos como persona, usa:

```bash
ODD_GOVERNANCE_MAINTENANCE=1 git commit -m "chore(odd): ..."
# O al abrir una sesión de mantenimiento con un agente:
ODD_GOVERNANCE_MAINTENANCE=1 <tu-cliente-ia>
```

Todo cambio de gobernanza dispara `ADR_REQUIRED` en `adr:check`.

## 7. Diferencias con `ODD_AGENTIC_ARCHITECTURE_MVP.md`

1. **Adaptadores multi-herramienta:** `AGENTS.md` y `.agents/` son la fuente única; se agregaron adaptadores delgados para Claude Code (`.claude/`), Gemini CLI (`.gemini/`, `GEMINI.md`), GitHub Copilot (`.github/copilot-instructions.md`) y Git hooks universales (`.githooks/`) para cubrir también clientes GPT/Codex/OpenCode/Cursor sin hooks propietarios.
2. **Stack real:** .NET 8, EF Core 9 + Pomelo MySQL, Angular 20 (no .NET 10 / EF 10 / Angular 18).
3. **Misión Piloto #1:** `Domain` no depende de `Application` (lo comprueban las pruebas de arquitectura), así que la misión es el bug de cupo nulo de reinscripción. Ver [MISION_PILOTO_Y_DEMO.md](MISION_PILOTO_Y_DEMO.md).
4. **Pre-inferencia:** ya hace grafo + PageRank (el doc lo dejaba para después); el parser es por expresiones regulares y puede cambiarse por Tree-sitter sin tocar la interfaz.
5. **Controles extra:** `guard-edit`, `odd:approve` con confirmación `ask` y huella SHA-256, `tdd:red/green`, NetArchTest, telemetría y CI.
6. **Scripts eliminados** (no aplican a ODD): chunks, manifiestos, stash, `verify-ddl`, `db:sync`.

## 8. Limitaciones conocidas

- Los hooks de terminal son heurísticos; las compuertas finales (huellas, pruebas, CI, revisión humana) no dependen de ellos.
- La suite unitaria del frontend no compila hoy (14 de 30 specs sin `import { describe, it, expect } from 'vitest'`). El CI solo construye el frontend.
- Sin aislamiento multi-tenant implementado todavía (ver `.agents/knowledge/active-tenants.md`).
