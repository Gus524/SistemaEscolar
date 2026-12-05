import fs from 'node:fs';
import path from 'node:path';
import { isTestFile, PATHS } from '../lib/common';
import { readActiveSpec, type ActiveSpecState } from '../spec-init';
import { appendTelemetry } from '../lib/telemetry';

/**
 * Guardián de ediciones (PreToolUse de Edit/Write/MultiEdit/NotebookEdit en Claude Code).
 * Decide por fase ODD y por subagente quién puede escribir qué. Bloquea con exit 2.
 */

export const RED_AGENTS = new Set(['domain-quality-testing-expert', 'frontend-qa-expert']);
export const GREEN_AGENTS: Record<string, string> = {
  'tactical-ddd-modeler': `${PATHS.backendDir}/`,
  'frontend-component-implementer': `${PATHS.frontendDir}/`,
};

/** Controles que ningún agente puede editar. Una persona los cambia por PR (o con ODD_GOVERNANCE_MAINTENANCE=1). */
const PROTECTED = ['.sdd/', '.claude/', 'scripts/sdd/', 'scripts/agent-lint/', '.agents/hooks.json', `${PATHS.backendDir}/SistemaEscolar.ArchitectureTests/`, '.github/workflows/'];
const APP_CODE = [`${PATHS.backendDir}/`, `${PATHS.frontendDir}/`, 'database/'];

export interface EditDecision {
  allow: boolean;
  reason?: string;
}

const deny = (reason: string): EditDecision => ({ allow: false, reason: `[GOBERNANZA] ${reason}` });
const allow: EditDecision = { allow: true };

export function evaluateEdit(relPath: string, agentType: string | undefined, spec: ActiveSpecState | null, maintenance = false): EditDecision {
  const file = relPath.replace(/\\/g, '/').replace(/^\.\//, '');
  if (file.startsWith('../') || path.isAbsolute(file)) return allow;

  if (PROTECTED.some((p) => file === p || file.startsWith(p))) {
    return maintenance ? allow : deny(`'${file}' es un control del entorno. Ningún agente lo edita; una persona lo cambia por Pull Request.`);
  }

  const isAppCode = APP_CODE.some((p) => file.startsWith(p)) && !file.includes('/.agents/');
  if (!isAppCode) {
    if (agentType === 'explorer') return deny('El explorer es de solo lectura.');
    if (spec && file === spec.qa_report && !RED_AGENTS.has(agentType ?? '')) {
      return deny('El reporte QA lo completa el agente QA del alcance, no el orquestador.');
    }
    return allow;
  }

  if (!spec) return deny("No hay una tarea ODD activa. Inicia una con /odd-nueva (bun run spec:init) antes de tocar código.");
  if (spec.current_phase < 2) return deny(`La tarea está en la Fase ${spec.current_phase}: no se escribe código antes de la aprobación humana 1.`);
  if (spec.current_phase > 2) return deny(`La tarea está en la Fase ${spec.current_phase}: para cambiar código, retrocede a la Fase 2 con phase:advance --reason.`);

  const test = isTestFile(file);
  if (agentType && RED_AGENTS.has(agentType)) {
    return test ? allow : deny(`${agentType} escribe pruebas (RED), no código de producción: '${file}'.`);
  }
  if (agentType && agentType in GREEN_AGENTS) {
    if (test) return deny(`Las pruebas RED son oráculos inmutables: ${agentType} no puede editar '${file}'.`);
    if (!spec.tdd?.red_at) return deny("Todavía no hay pruebas RED registradas (bun run tdd:red): no se implementa antes de RED.");
    if (!file.startsWith(GREEN_AGENTS[agentType])) return deny(`${agentType} no trabaja fuera de ${GREEN_AGENTS[agentType]}: '${file}'.`);
    return allow;
  }
  return deny('El orquestador no escribe código ni pruebas: delega en el subagente QA/TDD (RED) o en el implementador (GREEN).');
}

function main() {
  let payload: any = {};
  try {
    payload = JSON.parse(fs.readFileSync(0, 'utf8') || '{}');
  } catch {
    process.exit(0);
  }
  const target: string | undefined = payload.tool_input?.file_path ?? payload.tool_input?.notebook_path;
  if (!target) process.exit(0);

  const projectDir = process.env.CLAUDE_PROJECT_DIR ?? payload.cwd ?? process.cwd();
  const rel = path.relative(projectDir, path.resolve(projectDir, target));
  const agent: string | undefined = payload.agent_type;
  const decision = evaluateEdit(rel, agent, readActiveSpec(), process.env.ODD_GOVERNANCE_MAINTENANCE === '1');

  if (!decision.allow) {
    appendTelemetry({ event: 'blocked', tool: payload.tool_name, agent: agent ?? 'main', target: rel, reason: decision.reason });
    console.error(decision.reason);
    process.exit(2);
  }
}

if (import.meta.main) {
  main();
}
