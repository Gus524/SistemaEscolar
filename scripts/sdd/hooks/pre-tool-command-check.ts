import fs from 'node:fs';
import { appendTelemetry } from '../lib/telemetry';
import { readActiveSpec } from '../spec-init';

/**
 * Guardián de comandos de terminal (PreToolUse / BeforeTool agnóstico).
 *
 * Formatos de entrada aceptados por stdin:
 *  - Claude Code / Gemini CLI: { "tool_name": "Bash|run_shell_command", "tool_input": { "command": "..." } } → exit 2 + stderr.
 *  - Agnóstico: { "toolCall": { "name": "...", "args": { "CommandLine" | "command": "..." } } } → JSON { decision, reason }.
 */

export interface Decision {
  decision: 'allow' | 'deny';
  reason?: string;
}

export interface GuardContext {
  /** true cuando las pruebas RED ya están registradas: los oráculos no se pueden tocar. */
  oraclesLocked: boolean;
}

const TEST_PATH = /(SistemaEscolar\.[A-Za-z]+Tests\/|\.spec\.ts\b)/;
const PROTECTED_PATH = /(^|[\s'"=/])(\.sdd\/|\.claude\/|CLAUDE\.md\b|\.gemini\/|GEMINI\.md\b|\.githooks\/|\.github\/copilot-instructions\.md\b|\.github\/workflows\/|scripts\/sdd\/|scripts\/agent-lint\/|\.agents\/hooks\.json|SistemaEscolar\.ArchitectureTests\/)/;
const WRITE_OPERATION = /((?<![0-9&=-])>{1,2}(?!&)|\btee\b|\bsed\s+(-[a-zA-Z]*i|--in-place)|\bperl\s+-[a-zA-Z]*i|\bmv\b|\bcp\b|\brm\b|\btruncate\b|\bdd\b|\bchmod\b|\bln\b|\bgit\s+(checkout|restore)\b|writeFile|\bpython3?\s+-c|\bnode\s+-e|\bbun\s+-e)/;

const RULES: { test: (cmd: string, ctx: GuardContext) => boolean; reason: string }[] = [
  {
    test: (cmd) => /(^|[;&|(]\s*)(dotnet\s+test|npm\s+(run\s+)?test|(npx\s+|bunx\s+)?ng\s+test|pytest|vitest|npx\s+vitest)\b/.test(cmd),
    reason: 'Pruebas no acotadas. Ejecuta exclusivamente: bun run test:scoped --bc=<Contexto> [--scope=frontend].',
  },
  {
    test: (cmd) => /(^|[;&|(]\s*)bun\s+test\b/.test(cmd) && !/bun\s+test\s+(\.\/)?scripts\//.test(cmd),
    reason: "'bun test' solo se permite para las pruebas de gobernanza: bun test scripts/sdd scripts/agent-lint.",
  },
  {
    test: (cmd) => /\bgit\s+push\b[^;&|]*(\s--force(-with-lease)?\b|\s-f\b)/.test(cmd),
    reason: 'Push forzado prohibido.',
  },
  {
    test: (cmd) => /\bgit\s+push\b[^;&|]*\b(main|master|develop)\b/.test(cmd),
    reason: 'Push directo a main/develop prohibido: la integración se hace por Pull Request con aprobación humana.',
  },
  {
    test: (cmd) => /\bgit\s+merge\b/.test(cmd) || /\bgh\s+pr\s+merge\b/.test(cmd) || /\bgh\s+api\b[^;&|]*\/merge\b/.test(cmd),
    reason: 'Fusión prohibida para agentes: solo una persona aprueba e integra el Pull Request (aprobación humana 2).',
  },
  {
    test: (cmd) => /\bgit\s+reset\s+[^;&|]*--hard\b/.test(cmd) || /\bgit\s+clean\s+-[a-zA-Z]*f/.test(cmd),
    reason: 'Comando git destructivo prohibido (reset --hard / clean -f).',
  },
  {
    test: (cmd) =>
      /\bgit\s+commit\b[^;&|]*(\s--no-verify\b|\s-[a-zA-Z]*n[a-zA-Z]*\b)/.test(cmd) ||
      /\bgit\s+push\b[^;&|]*\s--no-verify\b/.test(cmd),
    reason: 'Saltarse los Git hooks (--no-verify / -n) está prohibido para agentes.',
  },
  {
    test: (cmd) =>
      /\bgit\s+config\b[^;&|]*core\.hooksPath\b/i.test(cmd) ||
      /\bgit\b[^;&|]*\s-c\s+['"]?core\.hooksPath\s*=/i.test(cmd),
    reason: 'Modificar o anular core.hooksPath está prohibido para agentes: los Git hooks son parte de la gobernanza.',
  },
  {
    test: (cmd) => /\bODD_(GOVERNANCE_MAINTENANCE|SKIP_GIT_GUARD)\s*=/.test(cmd),
    reason: 'Activar banderas de mantenimiento o salto de gobernanza desde la terminal está prohibido para agentes.',
  },
  {
    test: (cmd) => /\brm\s+(-[a-zA-Z]*r[a-zA-Z]*f|-[a-zA-Z]*f[a-zA-Z]*r|-r\s+-f|-f\s+-r)\b/.test(cmd),
    reason: 'rm -rf prohibido para agentes.',
  },
  {
    test: (cmd) => /\bodd:approve\b/.test(cmd) || /scripts\/sdd\/approve\.ts/.test(cmd),
    reason: 'La aprobación humana 1 (odd:approve) solo la ejecuta el desarrollador en su propia terminal.',
  },
  {
    test: (cmd) => PROTECTED_PATH.test(cmd) && WRITE_OPERATION.test(cmd),
    reason: 'Escritura sobre archivos de gobernanza o estado (.sdd, .claude, .gemini, .githooks, scripts/sdd, pruebas de arquitectura) prohibida para agentes.',
  },
  {
    test: (cmd, ctx) => ctx.oraclesLocked && TEST_PATH.test(cmd) && WRITE_OPERATION.test(cmd),
    reason: 'Las pruebas RED son oráculos inmutables: no se modifican desde la terminal en la fase GREEN.',
  },
];

export function evaluateCommand(command: string, ctx: GuardContext = { oraclesLocked: false }): Decision {
  const cmd = command.trim();
  if (!cmd) return { decision: 'allow' };
  for (const rule of RULES) {
    if (rule.test(cmd, ctx)) return { decision: 'deny', reason: `[GOBERNANZA] ${rule.reason}` };
  }
  return { decision: 'allow' };
}

export function currentContext(): GuardContext {
  const spec = readActiveSpec();
  return { oraclesLocked: Boolean(spec?.tdd?.red_at) };
}

function main() {
  let raw = '';
  try {
    raw = fs.readFileSync(0, 'utf8');
  } catch {
    raw = '';
  }
  let payload: any = {};
  try {
    payload = raw.trim() ? JSON.parse(raw) : {};
  } catch {
    process.exit(0);
  }

  const isExitProtocol = typeof payload.tool_name === 'string';
  const command: string = isExitProtocol
    ? payload.tool_input?.command ?? ''
    : payload.toolCall?.args?.CommandLine ?? payload.toolCall?.args?.command ?? '';
  const result = evaluateCommand(command, currentContext());

  if (result.decision === 'deny') {
    const agent = payload.agent_type ?? (process.env.ODD_AGENT_ROLE?.trim() || 'main');
    appendTelemetry({ event: 'blocked', tool: isExitProtocol ? payload.tool_name : payload.toolCall?.name, agent, target: command, reason: result.reason });
  }
  if (isExitProtocol) {
    if (result.decision === 'deny') {
      console.error(result.reason);
      process.exit(2);
    }
    process.exit(0);
  }
  console.log(JSON.stringify(result));
}

if (import.meta.main) {
  main();
}
