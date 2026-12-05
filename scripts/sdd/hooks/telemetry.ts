import fs from 'node:fs';
import path from 'node:path';
import { appendTelemetry } from '../lib/telemetry';

/** PostToolUse: registra cada acción de la sesión y sus subagentes en .sdd/telemetry.jsonl. */
function main() {
  let payload: any = {};
  try {
    payload = JSON.parse(fs.readFileSync(0, 'utf8') || '{}');
  } catch {
    return;
  }
  const input = payload.tool_input ?? {};
  const projectDir = process.env.CLAUDE_PROJECT_DIR ?? payload.cwd ?? process.cwd();
  const file = input.file_path ?? input.notebook_path;
  const target = file ? path.relative(projectDir, path.resolve(projectDir, file)) : input.command ?? input.pattern ?? input.subagent_type ?? null;
  appendTelemetry({ event: 'tool', tool: payload.tool_name, agent: payload.agent_type ?? 'main', target });
}

main();
