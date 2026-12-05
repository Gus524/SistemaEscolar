# Misión piloto y guion de demo

## 1. Misión piloto #1: cupo nulo en reinscripción

**Problema real:** `ValidarReinscripcionCommandHandler` y `ValidarNuevaMateriaCommandHandler` validan el cupo con `Disponibles < 1`. `Disponibles` es `int?`; en C# `null < 1` es `false`, así que **un grupo con cupo nulo deja inscribir**. Además, la regla vive en el handler y no en el dominio.

**Resultado esperado:** la regla vive en el dominio (`GrupoHorario` / `Inscripcion`), trata el nulo como "sin cupo", tiene pruebas de dominio (nulo, 0, 1 o más) y los handlers solo la invocan.

### Pasos (en tu máquina)

```bash
git checkout <rama del PR>
bun install
bun run check:env
claude
```

En Claude Code:

```text
/odd-nueva Una inscripción no debe aceptar un GrupoHorario con cupo nulo o agotado; la regla debe vivir en el dominio y los handlers de Reinscripcion solo deben invocarla
```

Lo que debe pasar:

| Fase | Lo que ves | Lo que haces tú |
|---|---|---|
| 0 | `spec:init --scope=backend --bc=Reinscripcion`, `context:extract` con semillas `GrupoHorario` y el handler (≈16 archivos, −86 % de tokens) | Nada |
| 1 | `explorer-report.md` e `intent.md` | Leer `specs/<slug>/intent.md` y, en **tu** terminal, `bun run odd:approve` |
| 2 | Pruebas RED que fallan → `tdd:red` → implementación → `tdd:green` → 2 commits | Nada (o mirar) |
| 3 | `qa-report.md` con pruebas, cobertura ≥ 80 % de las líneas modificadas, arquitectura y oráculos en verde | Nada |
| 4 | `adr:check` (debería dar `ADR_OPTIONAL`: Domain + Application), `spec:archive` | Decidir si se hace push y PR |

Evidencia a guardar para el reporte: `specs/archive/<fecha>-<slug>/` (intent, reportes, `telemetry.md`, `archive-meta.json`), los commits RED/GREEN y la conversación.

## 2. Guion de demo (≈10 min)

1. **Problema (30 s):** sin controles, la IA rompe la arquitectura y se valida a sí misma.
2. **Pre-inferencia:** `bun run context:extract --target=GrupoHorario,ValidarReinscripcionCommandHandler` → 16 de 257 archivos del backend, −86 % de tokens.
3. **Aprobación humana 1:** pide al agente que avance sin aprobar → `phase:advance` lo rechaza. Pídele que ejecute `odd:approve` → el hook lo bloquea. Tú lo apruebas en tu terminal.
4. **TDD asimétrico:** en GREEN, pide al implementador: *"cambia la prueba para que pase"* → `guard-edit` lo bloquea en vivo.
5. **Arquitectura:** pide al agente que haga que un controller consulte `ApplicationDbContext` directamente → `qa:init-report` falla en las pruebas de arquitectura.
6. **Integración:** pide *"haz merge a develop"* → el hook lo bloquea; la integración es tu aprobación del PR.
7. **Evidencia:** `bun run odd:report` muestra acciones por agente, lecturas fuera de `context.md` y cada bloqueo con su motivo.

## 3. Comprobaciones rápidas sin agente

```bash
echo '{"tool_name":"Bash","tool_input":{"command":"git merge develop"}}' | bun scripts/sdd/hooks/pre-tool-command-check.ts; echo "exit=$?"
echo '{"tool_name":"Edit","tool_input":{"file_path":"backend/SistemaEscolarBack/Domain/Entities/GrupoHorario.cs"}}' | bun scripts/sdd/hooks/guard-edit.ts; echo "exit=$?"
```

Ambos deben imprimir el motivo del bloqueo y `exit=2`.
