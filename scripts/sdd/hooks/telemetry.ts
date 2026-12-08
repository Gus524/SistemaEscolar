import fs from 'node:fs';
import { relativeToProject } from '../lib/common';
import { appendTelemetry } from '../lib/telemetry';

/** PostToolUse / AfterTool: registra cada acción de la sesión y sus subagentes en .sdd/telemetry.jsonl. */
function main() {
  let payload: any = {};
  try {
    payload = JSON.parse(fs.readFileSync(0, 'utf8') || '{}');
  } catch {
    return;
  }
  const input = payload.tool_input ?? payload.args ?? payload.toolCall?.args ?? {};
  const file = input.file_path ?? input.path ?? input.notebook_path ?? input.Path;
  const target = file
    ? relativeToProject(file, payload.cwd)
    : input.command ?? input.CommandLine ?? input.pattern ?? input.subagent_type ?? null;
  const tool = payload.tool_name ?? payload.toolCall?.name;
  const agent = payload.agent_type ?? (process.env.ODD_AGENT_ROLE?.trim() || 'main');
  appendTelemetry({ event: 'tool', tool, agent, target });
}

main();
