@AGENTS.md

# Gemini en este repositorio

Todo lo declarado en `AGENTS.md` aplica sin cambios. Este archivo es solo la traducción de capacidades para Gemini CLI / Antigravity.

## Traducción de capacidades

| Capacidad en `.agents/` | Herramienta en Gemini CLI / Antigravity |
|---|---|
| `read_files` | `read_file` |
| `search_files` | `grep_search`, `glob` |
| `edit_files` | `write_file`, `replace`, `edit_file` |
| `run_command` | `run_shell_command` / `run_command` |
| `delegate_subagent` | Subagentes nativos invocando la definición canónica en `.agents/`, `backend/.agents/` o `frontend/.agents/` |
| `ask_developer` | Pregunta directa al desarrollador y pausa hasta recibir respuesta |

## Controles activos

- En Gemini CLI, `.gemini/settings.json` activa `BeforeTool` (`pre-tool-command-check` y `guard-edit`) y `AfterTool` (`telemetry`).
- Si el cliente no envía `agent_type` en los hooks, exporta `ODD_AGENT_ROLE=<nombre-del-agente>` para los subagentes RED/GREEN.
- Como barrera universal complementaria, activa los Git hooks con `bun run hooks:install`.
