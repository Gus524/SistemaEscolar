import fs from 'node:fs';
import path from 'node:path';

export interface ActiveSpecState {
  slug: string;
  scope: string;
  bc?: string;
  current_phase: number;
  phase_name: string;
  phase_confirmed: boolean;
  confirmed_phase: number;
  last_user_selection?: string;
  spec_dir: string;
  design_file: string;
  tasks_file: string;
  explorer_report: string;
  chunks_dir: string;
  manifests_dir: string;
  reports_dir: string;
  qa_report: string;
  updated_at: string;
}

const PHASE_NAMES: Record<number, string> = {
  0: 'Intake',
  1: 'Exploration',
  2: 'Trade-Offs',
  3: 'Business Rules',
  4: 'Blueprint',
  5: 'Chunks',
  6: 'QA',
  7: 'ADR',
  8: 'Archival'
};

export function getActiveSpecPath(): string {
  return path.resolve(process.cwd(), '.sdd', 'active_spec.json');
}

export function readActiveSpec(): ActiveSpecState | null {
  const specPath = getActiveSpecPath();
  if (!fs.existsSync(specPath)) return null;
  try {
    const raw = fs.readFileSync(specPath, 'utf8');
    return JSON.parse(raw) as ActiveSpecState;
  } catch {
    return null;
  }
}

export function assertPhase(requiredPhase: number, callingScriptName: string = 'governance-script'): ActiveSpecState {
  const spec = readActiveSpec();
  if (!spec) {
    console.error(`[GOVERNANCE ERROR] ${callingScriptName} failed: No active spec found in .sdd/active_spec.json. Execute 'bun run spec:init' first.`);
    process.exit(1);
  }

  if (spec.current_phase !== requiredPhase) {
    console.error(`[GOVERNANCE BREACH] ${callingScriptName} failed: Spec '${spec.slug}' is at Phase ${spec.current_phase} (${spec.phase_name}), but Phase ${requiredPhase} is required by this script.`);
    console.error(`Next Action Required: Execute 'bun run phase:advance --from=${spec.current_phase} --to=${spec.current_phase + 1}' after user confirmation.`);
    process.exit(1);
  }

  if (requiredPhase > 1 && !spec.phase_confirmed && spec.confirmed_phase < requiredPhase - 1) {
    console.error(`[GOVERNANCE BREACH] ${callingScriptName} failed: Phase ${requiredPhase - 1} has NOT been confirmed by developer via ask_question.`);
    console.error(`Next Action Required: Execute ask_question for Phase ${requiredPhase - 1} and run 'bun run phase:advance --from=${requiredPhase - 1} --to=${requiredPhase} --user-selection="..."'.`);
    process.exit(1);
  }

  return spec;
}

export function updateActiveSpec(partial: Partial<ActiveSpecState>): ActiveSpecState | null {
  const current = readActiveSpec();
  if (!current && !partial.slug) {
    console.error("ERROR: No active spec found and no slug provided to updateActiveSpec.");
    return null;
  }
  const slug = partial.slug ?? current!.slug;
  const scope = partial.scope ?? current!.scope ?? 'backend';
  const phase = partial.current_phase ?? current!.current_phase ?? 1;

  const designFileName = scope === 'frontend' ? 'frontend-design.md' : 'backend-design.md';
  const tasksFileName = scope === 'frontend' ? 'frontend-tasks.md' : 'backend-tasks.md';

  const updated: ActiveSpecState = {
    slug,
    scope,
    bc: partial.bc ?? current?.bc,
    current_phase: phase,
    phase_name: PHASE_NAMES[phase] || 'Unknown',
    phase_confirmed: partial.phase_confirmed ?? current?.phase_confirmed ?? (phase === 1),
    confirmed_phase: partial.confirmed_phase ?? current?.confirmed_phase ?? (phase === 1 ? 1 : 0),
    last_user_selection: partial.last_user_selection ?? current?.last_user_selection,
    spec_dir: `specs/${slug}`,
    design_file: `specs/${slug}/${designFileName}`,
    tasks_file: `specs/${slug}/${tasksFileName}`,
    explorer_report: `specs/${slug}/explorer-report.md`,
    chunks_dir: `specs/${slug}/chunks`,
    manifests_dir: `specs/${slug}/manifests`,
    reports_dir: `specs/${slug}/reports`,
    qa_report: `specs/${slug}/reports/qa-report.md`,
    updated_at: new Date().toISOString()
  };

  const sddDir = path.resolve(process.cwd(), '.sdd');
  if (!fs.existsSync(sddDir)) {
    fs.mkdirSync(sddDir, { recursive: true });
  }

  fs.writeFileSync(getActiveSpecPath(), JSON.stringify(updated, null, 2), 'utf8');
  return updated;
}

function main() {
  const args = process.argv.slice(2);
  const slugArg = args.find(a => a.startsWith('--slug='))?.split('=')[1];
  const scopeArg = args.find(a => a.startsWith('--scope='))?.split('=')[1] || 'backend';
  const phaseArg = args.find(a => a.startsWith('--phase='))?.split('=')[1];
  const bcArg = args.find(a => a.startsWith('--bc='))?.split('=')[1];

  if (!slugArg) {
    const existing = readActiveSpec();
    if (existing) {
      console.log(`ACTIVE SPEC: ${existing.slug} | Scope: ${existing.scope} | BC: ${existing.bc || 'N/A'} | Phase ${existing.current_phase} (${existing.phase_name}) [Confirmed: ${existing.phase_confirmed}]`);
      process.exit(0);
    }
    console.error("Usage: bun scripts/sdd/spec-init.ts --slug=<slug-name> [--scope=backend|frontend|fullstack] [--bc=<BCName>] [--phase=1]");
    process.exit(1);
  }

  const phaseNum = phaseArg ? parseInt(phaseArg, 10) : 1;
  const specDir = path.resolve(process.cwd(), 'specs', slugArg);
  const chunksDir = path.resolve(specDir, 'chunks');
  const manifestsDir = path.resolve(specDir, 'manifests');
  const reportsDir = path.resolve(specDir, 'reports');

  if (!fs.existsSync(specDir)) fs.mkdirSync(specDir, { recursive: true });
  if (!fs.existsSync(chunksDir)) fs.mkdirSync(chunksDir, { recursive: true });
  if (!fs.existsSync(manifestsDir)) fs.mkdirSync(manifestsDir, { recursive: true });
  if (!fs.existsSync(reportsDir)) fs.mkdirSync(reportsDir, { recursive: true });

  const state = updateActiveSpec({
    slug: slugArg,
    scope: scopeArg,
    bc: bcArg,
    current_phase: phaseNum,
    phase_confirmed: true,
    confirmed_phase: phaseNum
  })!;

  console.log(`OK: Spec initialized for '${slugArg}' [Scope: ${scopeArg}, BC: ${state.bc || 'N/A'}, Phase: ${state.current_phase} (${state.phase_name})]. Directories scaffolded at specs/${slugArg}/`);
}

if (import.meta.main) {
  main();
}

