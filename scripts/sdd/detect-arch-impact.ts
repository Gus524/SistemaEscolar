import {
  changedFilesSince,
  diffTextSince,
  flag,
  git,
  isProductionFile,
  parseArgs,
  PATHS,
  resolveBaseRef,
  type ChangedFile,
} from './lib/common';
import { readActiveSpec } from './spec-init';

export type Verdict = 'ADR_REQUIRED' | 'ADR_OPTIONAL';

export interface Signal {
  id: 'dependencias' | 'puertos' | 'persistencia' | 'gobernanza' | 'capas' | 'nuevo-contexto';
  reason: string;
  files: string[];
}

export interface ImpactReport {
  verdict: Verdict;
  base: string | null;
  changed_files: number;
  signals: Signal[];
}

export interface ImpactInput {
  files: ChangedFile[];
  diffText: string;
  /** ¿Existía este directorio en el commit base? */
  existsAtBase: (dir: string) => boolean;
  base?: string | null;
}

const BACKEND = PATHS.backendDir;
const APP = PATHS.frontendApp;

const DEPENDENCY_FILE =
  /(\.csproj|\.sln|(^|\/)package\.json|(^|\/)angular\.json|(^|\/)eslint\.config\.[a-z]+|(^|\/)\.eslintrc[^/]*|(^|\/)\.editorconfig|(^|\/)global\.json|(^|\/)Directory\.Build\.(props|targets)|(^|\/)tsconfig[^/]*\.json)$/;
const GOVERNANCE_PREFIXES = ['.agents/', 'backend/.agents/', 'frontend/.agents/', 'scripts/', '.github/workflows/', '.claude/', '.gemini/', '.githooks/'];
const GOVERNANCE_FILES = ['AGENTS.md', 'CLAUDE.md', 'GEMINI.md', '.github/copilot-instructions.md'];
const PERSISTENCE_DIRS = ['Persistence/Contexts/', 'Persistence/Migrations/', 'Persistence/SqlScripts/', 'Persistence/Configuration/'];
const PERSISTENCE_DIFF = /^[+-](?![+-]).*\b(HasQueryFilter|IgnoreQueryFilters|TenantIsolationFilter|SoftDeleteFilter|DbContext)\b/m;
const BACKEND_LAYERS = ['Domain', 'Application', 'Persistence', 'Identity', 'Common', 'WebApi'];

/** Capa de un archivo de producción: una de BACKEND_LAYERS, 'Frontend' o null. */
export function layerOf(filePath: string): string | null {
  if (!isProductionFile(filePath)) return null;
  if (filePath.startsWith(`${APP}/`)) return 'Frontend';
  const rest = filePath.slice(BACKEND.length + 1);
  const layer = rest.split('/')[0];
  return BACKEND_LAYERS.includes(layer) ? layer : null;
}

/** Directorio de contexto que crea un archivo nuevo (si el archivo cae dentro de uno). */
export function contextDirOf(filePath: string): string | null {
  const patterns = [
    new RegExp(`^(${BACKEND}/Application/Features/[^/]+)/`),
    new RegExp(`^(${APP}/features/[^/]+/[^/]+)/`),
    new RegExp(`^(${APP}/core/services/[^/]+)/`),
  ];
  for (const pattern of patterns) {
    const match = filePath.match(pattern);
    if (match) return match[1];
  }
  return null;
}

export function detectArchImpact(input: ImpactInput): ImpactReport {
  const signals: Signal[] = [];
  const add = (id: Signal['id'], reason: string, files: string[]) => {
    if (files.length > 0) signals.push({ id, reason, files: [...new Set(files)].sort() });
  };
  const paths = input.files.map((f) => f.path.replace(/\\/g, '/')).filter((p) => !p.startsWith('specs/'));

  add('dependencias', 'Cambian archivos de proyecto o dependencias (csproj, sln, package.json, angular.json, tsconfig, eslint…).', paths.filter((p) => DEPENDENCY_FILE.test(p)));

  add(
    'puertos',
    'Cambian contratos de puertos (Application/Interfaces) o barriles públicos (index.ts) del frontend.',
    paths.filter(
      (p) =>
        (p.startsWith(`${BACKEND}/`) && /\/(Interfaces|Ports)\//.test(p)) ||
        (p.startsWith(`${APP}/`) && p.endsWith('/index.ts')),
    ),
  );

  const persistenceFiles = paths.filter((p) => p.startsWith(`${BACKEND}/`) && PERSISTENCE_DIRS.some((d) => p.includes(d)));
  if (PERSISTENCE_DIFF.test(input.diffText)) persistenceFiles.push('(diff: filtros globales o DbContext)');
  add('persistencia', 'Cambia la configuración de persistencia: DbContext, migraciones, scripts SQL, configuraciones o filtros globales.', persistenceFiles);

  add(
    'gobernanza',
    'Cambian archivos de gobernanza del entorno agéntico o pipelines (.agents, scripts, .claude, .gemini, .githooks, workflows).',
    paths.filter((p) => GOVERNANCE_PREFIXES.some((prefix) => p.startsWith(prefix)) || GOVERNANCE_FILES.includes(p)),
  );

  const layers = new Map<string, string[]>();
  for (const p of paths) {
    const layer = layerOf(p);
    if (layer) layers.set(layer, [...(layers.get(layer) ?? []), p]);
  }
  const backendLayers = [...layers.keys()].filter((l) => l !== 'Frontend');
  if (backendLayers.length >= 3 || (backendLayers.length >= 1 && layers.has('Frontend'))) {
    add('capas', `El cambio cruza capas a la vez: ${[...layers.keys()].sort().join(' + ')}.`, [...layers.values()].flat());
  }

  const newContexts = input.files
    .filter((f) => f.status === 'A')
    .map((f) => contextDirOf(f.path))
    .filter((dir): dir is string => dir !== null && !input.existsAtBase(dir));
  add('nuevo-contexto', 'Se crea un contexto o feature nueva (carpeta que no existía en la base).', newContexts);

  return {
    verdict: signals.length > 0 ? 'ADR_REQUIRED' : 'ADR_OPTIONAL',
    base: input.base ?? null,
    changed_files: paths.length,
    signals,
  };
}

/** Recolecta el diff real del repositorio y evalúa el impacto. */
export function checkRepository(explicitBase?: string): ImpactReport {
  const base = resolveBaseRef(explicitBase, readActiveSpec()?.base_commit ?? undefined);
  return detectArchImpact({
    files: changedFilesSince(base),
    diffText: diffTextSince(base, '.cs'),
    existsAtBase: (dir) => (base ? git(['cat-file', '-e', `${base}:${dir}`]).status === 0 : false),
    base,
  });
}

export function formatReport(report: ImpactReport): string {
  const lines = [`[adr:check] Base: ${report.base ?? 'árbol de trabajo vs HEAD'} | Archivos cambiados: ${report.changed_files}`];
  lines.push(`[adr:check] Dictamen: ${report.verdict}`);
  for (const signal of report.signals) {
    lines.push(`  - [${signal.id}] ${signal.reason}`);
    for (const file of signal.files.slice(0, 8)) lines.push(`      · ${file}`);
    if (signal.files.length > 8) lines.push(`      · … y ${signal.files.length - 8} más`);
  }
  if (report.verdict === 'ADR_REQUIRED') {
    lines.push('[adr:check] Se requiere un ADR nuevo o actualizado en .agents/memory/adrs/ antes de `bun run spec:archive`.');
  }
  return lines.join('\n');
}

function main() {
  const args = parseArgs(process.argv.slice(2));
  const report = checkRepository(flag(args, 'base'));
  console.log(args.flags.json ? JSON.stringify(report, null, 2) : formatReport(report));
  if (args.flags.strict && report.verdict === 'ADR_REQUIRED') process.exit(3);
}

if (import.meta.main) {
  main();
}
