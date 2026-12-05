import fs from 'node:fs';
import path from 'node:path';
import { flag, git, parseArgs, stateRoot } from './lib/common';

export const PHASE_NAMES: Record<number, string> = {
  0: 'Intake y pre-inferencia',
  1: 'Exploración e intención',
  2: 'TDD asimétrico',
  3: 'Gobernanza y QA',
  4: 'Memoria, ADR y cierre',
};

export const LAST_PHASE = 4;
export const SCOPES = ['backend', 'frontend', 'fullstack'] as const;
export type Scope = (typeof SCOPES)[number];

export interface IntentApproval {
  sha256: string;
  approved_at: string;
}

export interface TddRecord {
  red_at?: string;
  red_failure?: 'assertion' | 'compile';
  oracles: Record<string, string>;
  green_at?: string;
}

export interface QaRecord {
  automated: 'PASS' | 'FAIL';
  checks: { name: string; result: 'PASS' | 'FAIL' | 'N/A'; detail: string }[];
  generated_at: string;
}

export interface ActiveSpecState {
  slug: string;
  scope: Scope;
  bc?: string;
  current_phase: number;
  phase_name: string;
  base_commit: string | null;
  spec_dir: string;
  context_file: string;
  explorer_report: string;
  intent_file: string;
  reports_dir: string;
  qa_report: string;
  intent_approval?: IntentApproval;
  tdd?: TddRecord;
  qa?: QaRecord;
  history: { at: string; from: number; to: number; reason?: string }[];
  updated_at: string;
}

export function getSddDir(): string {
  return path.join(stateRoot(), '.sdd');
}

export function getActiveSpecPath(): string {
  return path.join(getSddDir(), 'active_spec.json');
}

export function resolveStatePath(relative: string): string {
  return path.isAbsolute(relative) ? relative : path.join(stateRoot(), relative);
}

export function readActiveSpec(): ActiveSpecState | null {
  const specPath = getActiveSpecPath();
  if (!fs.existsSync(specPath)) return null;
  try {
    return JSON.parse(fs.readFileSync(specPath, 'utf8')) as ActiveSpecState;
  } catch {
    return null;
  }
}

export function writeActiveSpec(state: ActiveSpecState): ActiveSpecState {
  fs.mkdirSync(getSddDir(), { recursive: true });
  const updated = { ...state, phase_name: PHASE_NAMES[state.current_phase] ?? 'Desconocida', updated_at: new Date().toISOString() };
  fs.writeFileSync(getActiveSpecPath(), JSON.stringify(updated, null, 2), 'utf8');
  return updated;
}

export function updateActiveSpec(partial: Partial<ActiveSpecState>): ActiveSpecState {
  const current = readActiveSpec();
  if (!current) throw new Error('No hay spec activa en .sdd/active_spec.json.');
  return writeActiveSpec({ ...current, ...partial });
}

/** Termina el proceso si no hay spec activa o si no está en alguna de las fases permitidas. */
export function assertPhase(allowed: number | number[], caller: string): ActiveSpecState {
  const phases = Array.isArray(allowed) ? allowed : [allowed];
  const spec = readActiveSpec();
  if (!spec) {
    console.error(`[GOBERNANZA] ${caller}: no hay spec activa. Ejecuta 'bun run spec:init' primero.`);
    process.exit(1);
  }
  if (!phases.includes(spec.current_phase)) {
    console.error(
      `[GOBERNANZA] ${caller}: la spec '${spec.slug}' está en la Fase ${spec.current_phase} (${spec.phase_name}); este comando requiere la Fase ${phases.join(' o ')}.`,
    );
    process.exit(1);
  }
  return spec;
}

export function buildInitialState(slug: string, scope: Scope, bc: string | undefined, baseCommit: string | null): ActiveSpecState {
  const dir = `specs/${slug}`;
  return {
    slug,
    scope,
    bc,
    current_phase: 0,
    phase_name: PHASE_NAMES[0],
    base_commit: baseCommit,
    spec_dir: dir,
    context_file: `${dir}/context.md`,
    explorer_report: `${dir}/explorer-report.md`,
    intent_file: `${dir}/intent.md`,
    reports_dir: `${dir}/reports`,
    qa_report: `${dir}/reports/qa-report.md`,
    history: [],
    updated_at: new Date().toISOString(),
  };
}

function main() {
  const args = parseArgs(process.argv.slice(2));
  const slug = flag(args, 'slug');
  const scope = (flag(args, 'scope') ?? 'backend') as Scope;
  const bc = flag(args, 'bc');

  if (!slug || !/^[a-z0-9][a-z0-9-]*$/.test(slug)) {
    console.error('Uso: bun run spec:init --slug=<slug-en-kebab-case> --scope=<backend|frontend|fullstack> --bc=<Contexto>');
    process.exit(1);
  }
  if (!SCOPES.includes(scope)) {
    console.error(`[GOBERNANZA] spec:init: alcance inválido '${scope}'. Usa backend, frontend o fullstack.`);
    process.exit(1);
  }

  const existing = readActiveSpec();
  if (existing && existing.slug !== slug) {
    console.error(
      `[GOBERNANZA] spec:init: ya hay una spec activa ('${existing.slug}', Fase ${existing.current_phase}). Ciérrala con 'bun run spec:archive' antes de abrir otra.`,
    );
    process.exit(1);
  }
  if (existing) {
    console.log(`ACTIVE SPEC: ${existing.slug} | Alcance: ${existing.scope} | Fase ${existing.current_phase} (${existing.phase_name})`);
    process.exit(0);
  }

  const head = git(['rev-parse', 'HEAD']);
  const baseCommit = head.status === 0 ? head.stdout.trim() : null;
  const state = writeActiveSpec(buildInitialState(slug, scope, bc, baseCommit));
  fs.mkdirSync(resolveStatePath(state.reports_dir), { recursive: true });

  console.log(
    `OK: Spec '${slug}' iniciada [Alcance: ${scope}, Contexto: ${bc ?? 'N/A'}, Fase 0 (${PHASE_NAMES[0]})]. Carpeta: ${state.spec_dir}/`,
  );
  console.log(`Siguiente paso: bun run context:extract --target=<archivo semilla> --budget=8000 --write`);
}

if (import.meta.main) {
  main();
}
