import fs from 'node:fs';
import { git, isProductionFile } from '../lib/common';
import { appendTelemetry } from '../lib/telemetry';
import { alteredOracles } from '../phase-advance';
import { readActiveSpec, type ActiveSpecState } from '../spec-init';
import { APP_CODE_PATHS, PROTECTED_PATHS } from './guard-edit';

/**
 * Guardián universal de Git (pre-commit y pre-push).
 * Funciona con cualquier cliente o LLM (Claude, GPT/Codex/Copilot, Gemini, Cursor, terminal)
 * porque se ejecuta en Git sin depender de hooks propietarios del IDE.
 */

export interface GitGuardDecision {
  allow: boolean;
  reason?: string;
}

export interface PreCommitOptions {
  maintenance?: boolean;
  alteredOracles?: string[];
}

const deny = (reason: string): GitGuardDecision => ({ allow: false, reason: `[GOBERNANZA/GIT] ${reason}` });
const allow: GitGuardDecision = { allow: true };

const PROTECTED_BRANCHES = new Set(['refs/heads/main', 'refs/heads/master', 'refs/heads/develop']);

export function evaluatePreCommit(
  stagedFiles: string[],
  spec: ActiveSpecState | null,
  options: PreCommitOptions = {},
): GitGuardDecision {
  const files = stagedFiles.map((f) => f.replace(/\\/g, '/').replace(/^\.\//, '')).filter(Boolean);
  if (files.length === 0) return allow;

  const maintenance = Boolean(options.maintenance);
  const protectedHits = files.filter((file) => PROTECTED_PATHS.some((p) => file === p || file.startsWith(p)));
  if (protectedHits.length > 0 && !maintenance) {
    return deny(
      `Archivos de gobernanza protegidos en el commit (${protectedHits.join(', ')}). Si eres una persona manteniendo el entorno, ejecuta: ODD_GOVERNANCE_MAINTENANCE=1 git commit ...`,
    );
  }

  const appFiles = files.filter((file) => APP_CODE_PATHS.some((p) => file.startsWith(p)) && !file.includes('/.agents/'));
  if (appFiles.length === 0) return allow;

  if (!spec) {
    return deny("No hay una tarea ODD activa. Inicia una con 'bun run spec:init' antes de commitear código de la aplicación.");
  }
  if (spec.current_phase < 2) {
    return deny(`La tarea '${spec.slug}' está en la Fase ${spec.current_phase}: no se commitea código antes de la aprobación humana 1 ('bun run odd:approve').`);
  }
  if (spec.current_phase > 2) {
    return deny(`La tarea '${spec.slug}' está en la Fase ${spec.current_phase}: el código queda congelado; retrocede a la Fase 2 con 'bun run phase:advance --from=${spec.current_phase} --to=2 --reason="..."'.`);
  }

  const prodFiles = appFiles.filter((file) => isProductionFile(file));
  if (!spec.tdd?.red_at && prodFiles.length > 0) {
    return deny("Todavía no hay pruebas RED registradas ('bun run tdd:red'): registra y commitea primero las pruebas RED.");
  }

  const altered = options.alteredOracles ?? (spec.tdd?.red_at ? alteredOracles(spec.tdd.oracles) : []);
  if (altered.length > 0) {
    return deny(`Se alteraron oráculos de prueba RED (${altered.join(', ')}). Restáuralos: el implementador no puede modificar pruebas RED.`);
  }

  return allow;
}

export function evaluatePrePush(stdinText: string): GitGuardDecision {
  for (const rawLine of stdinText.split('\n')) {
    const line = rawLine.trim();
    if (!line) continue;
    const parts = line.split(/\s+/);
    const remoteRef = parts[2];
    if (remoteRef && PROTECTED_BRANCHES.has(remoteRef)) {
      return deny(`Push directo a '${remoteRef.replace('refs/heads/', '')}' prohibido: integra mediante Pull Request con aprobación humana 2.`);
    }
  }
  return allow;
}

function runPreCommit() {
  const diff = git(['diff', '--cached', '--name-only', '--no-renames', '--diff-filter=ACMRD']);
  if (diff.status !== 0) process.exit(0);
  const staged = diff.stdout.split('\n').map((l) => l.trim()).filter(Boolean);
  const spec = readActiveSpec();
  const verdict = evaluatePreCommit(staged, spec, {
    maintenance: process.env.ODD_GOVERNANCE_MAINTENANCE === '1',
  });
  if (!verdict.allow) {
    appendTelemetry({ event: 'blocked', tool: 'git-pre-commit', agent: process.env.ODD_AGENT_ROLE?.trim() || 'git', target: staged.join(', '), reason: verdict.reason });
    console.error(verdict.reason);
    process.exit(1);
  }
}

function runPrePush() {
  let raw = '';
  try {
    raw = fs.readFileSync(0, 'utf8');
  } catch {
    raw = '';
  }
  const verdict = evaluatePrePush(raw);
  if (!verdict.allow) {
    appendTelemetry({ event: 'blocked', tool: 'git-pre-push', agent: process.env.ODD_AGENT_ROLE?.trim() || 'git', target: raw.trim(), reason: verdict.reason });
    console.error(verdict.reason);
    process.exit(1);
  }
}

if (import.meta.main) {
  const mode = process.argv[2];
  if (mode === 'pre-commit') runPreCommit();
  else if (mode === 'pre-push') runPrePush();
  else {
    console.error('Uso: bun scripts/sdd/hooks/git-guard.ts <pre-commit|pre-push>');
    process.exit(1);
  }
}
