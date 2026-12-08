import { spawnSync } from 'node:child_process';
import crypto from 'node:crypto';
import fs from 'node:fs';
import path from 'node:path';

/** Rutas reales del repositorio, relativas a la raíz. */
export const PATHS = {
  backendDir: 'backend/SistemaEscolarBack',
  backendSln: 'backend/SistemaEscolarBack/SistemaEscolarBack.sln',
  unitTests: 'backend/SistemaEscolarBack/SistemaEscolar.UnitTests/SistemaEscolar.UnitTests.csproj',
  integrationTests: 'backend/SistemaEscolarBack/SistemaEscolar.IntegrationTests/SistemaEscolar.IntegrationTests.csproj',
  architectureTests: 'backend/SistemaEscolarBack/SistemaEscolar.ArchitectureTests/SistemaEscolar.ArchitectureTests.csproj',
  frontendDir: 'frontend/SistemaEscolarFront',
  frontendApp: 'frontend/SistemaEscolarFront/src/app',
  adrDir: '.agents/memory/adrs',
} as const;

export interface ParsedArgs {
  flags: Record<string, string | true>;
  positional: string[];
}

/** Parsea `--clave=valor`, `--clave valor` y `--bandera`; el resto son posicionales. */
export function parseArgs(argv: string[]): ParsedArgs {
  const flags: Record<string, string | true> = {};
  const positional: string[] = [];
  for (let i = 0; i < argv.length; i++) {
    const arg = argv[i];
    if (!arg.startsWith('--')) {
      positional.push(arg);
      continue;
    }
    const body = arg.slice(2);
    const eq = body.indexOf('=');
    if (eq !== -1) {
      flags[body.slice(0, eq)] = body.slice(eq + 1);
    } else if (i + 1 < argv.length && !argv[i + 1].startsWith('--')) {
      flags[body] = argv[++i];
    } else {
      flags[body] = true;
    }
  }
  return { flags, positional };
}

export function flag(args: ParsedArgs, name: string): string | undefined {
  const value = args.flags[name];
  return typeof value === 'string' ? value : undefined;
}

function nonEmpty(value: string | undefined): string | undefined {
  return value && value.trim() ? value : undefined;
}

/** Raíz del repositorio Git actual (o undefined si no se ejecuta dentro de un repo Git). */
export function gitTopLevel(cwd?: string): string | undefined {
  const result = spawnSync('git', ['rev-parse', '--show-toplevel'], {
    cwd: cwd ?? process.cwd(),
    encoding: 'utf8',
    stdio: 'pipe',
  });
  return result.status === 0 && result.stdout?.trim() ? result.stdout.trim() : undefined;
}

/**
 * Raíz donde viven `.sdd/` y `specs/`. Las pruebas la redirigen con ODD_STATE_ROOT;
 * en hooks de cualquier cliente (Claude Code, Gemini CLI, Git hooks, etc.) resuelve
 * por variable de entorno o por la raíz Git para funcionar desde cualquier subcarpeta.
 */
export function stateRoot(): string {
  const root =
    nonEmpty(process.env.ODD_STATE_ROOT) ??
    nonEmpty(process.env.ODD_PROJECT_DIR) ??
    nonEmpty(process.env.CLAUDE_PROJECT_DIR) ??
    nonEmpty(process.env.GEMINI_PROJECT_DIR) ??
    gitTopLevel();
  return root ? path.resolve(root) : process.cwd();
}

/** Resuelve symlinks hasta el ancestro existente más profundo (funciona también para archivos nuevos). */
export function realPathBestEffort(targetPath: string): string {
  const abs = path.resolve(targetPath);
  const missingSegments: string[] = [];
  let cursor = abs;
  while (!fs.existsSync(cursor)) {
    const parent = path.dirname(cursor);
    if (parent === cursor) return abs;
    missingSegments.unshift(path.basename(cursor));
    cursor = parent;
  }
  try {
    return path.join(fs.realpathSync(cursor), ...missingSegments);
  } catch {
    return abs;
  }
}

/** Raíz de código del repositorio para normalizar rutas recibidas en hooks. */
export function projectRoot(fallbackCwd?: string): string {
  const root =
    nonEmpty(process.env.ODD_PROJECT_DIR) ??
    nonEmpty(process.env.CLAUDE_PROJECT_DIR) ??
    nonEmpty(process.env.GEMINI_PROJECT_DIR) ??
    gitTopLevel(nonEmpty(fallbackCwd)) ??
    nonEmpty(fallbackCwd);
  return root ? realPathBestEffort(root) : realPathBestEffort(process.cwd());
}

/** Normaliza una ruta de archivo relativa a la raíz física del repositorio, tolerando symlinks y subdirectorios en `cwd`. */
export function relativeToProject(target: string, fallbackCwd?: string): string {
  const rootDir = projectRoot(fallbackCwd);
  const baseDir = nonEmpty(fallbackCwd) ? path.resolve(fallbackCwd) : rootDir;
  const resolvedTarget = realPathBestEffort(path.resolve(baseDir, target));
  return path.relative(rootDir, resolvedTarget);
}

export function repoRoot(): string {
  return process.cwd();
}

export function sha256(content: string | Buffer): string {
  return crypto.createHash('sha256').update(content).digest('hex');
}

export function sha256File(filePath: string): string | null {
  return fs.existsSync(filePath) ? sha256(fs.readFileSync(filePath)) : null;
}

export interface CommandResult {
  status: number;
  stdout: string;
  stderr: string;
}

/** Ejecuta un comando sin shell (sin inyección por argumentos). */
export function run(cmd: string, args: string[], opts: { cwd?: string; inherit?: boolean } = {}): CommandResult {
  const result = spawnSync(cmd, args, {
    cwd: opts.cwd ?? repoRoot(),
    encoding: 'utf8',
    stdio: opts.inherit ? 'inherit' : 'pipe',
    maxBuffer: 64 * 1024 * 1024,
  });
  return {
    status: result.status ?? 1,
    stdout: result.stdout ?? '',
    stderr: result.stderr ?? (result.error ? String(result.error) : ''),
  };
}

export function git(args: string[]): CommandResult {
  return run('git', args);
}

export type ChangeStatus = 'A' | 'M' | 'D' | 'R';

export interface ChangedFile {
  path: string;
  status: ChangeStatus;
}

/** Commit base: --base, spec activa, o merge-base con develop/main. */
export function resolveBaseRef(explicit?: string, specBase?: string): string | null {
  if (explicit) return explicit;
  if (specBase) return specBase;
  for (const candidate of ['origin/develop', 'develop', 'origin/main', 'main']) {
    const mb = git(['merge-base', 'HEAD', candidate]);
    if (mb.status === 0 && mb.stdout.trim()) return mb.stdout.trim();
  }
  return null;
}

/** Archivos cambiados desde la base: commits + árbol de trabajo + archivos nuevos sin rastrear. */
export function changedFilesSince(base: string | null): ChangedFile[] {
  const byPath = new Map<string, ChangeStatus>();
  const addFromNameStatus = (output: string) => {
    for (const line of output.split('\n')) {
      const parts = line.trim().split('\t');
      if (parts.length < 2) continue;
      const code = parts[0][0] as ChangeStatus;
      const filePath = code === 'R' ? parts[2] : parts[1];
      if (filePath) byPath.set(filePath, code === 'R' ? 'A' : code);
    }
  };
  if (base) addFromNameStatus(git(['diff', '--name-status', base]).stdout);
  else addFromNameStatus(git(['diff', '--name-status', 'HEAD']).stdout);
  for (const untracked of git(['ls-files', '--others', '--exclude-standard']).stdout.split('\n')) {
    if (untracked.trim()) byPath.set(untracked.trim(), 'A');
  }
  return [...byPath.entries()].map(([p, status]) => ({ path: p, status })).sort((a, b) => a.path.localeCompare(b.path));
}

/** Diff desde la base limitado a una extensión; los archivos nuevos sin rastrear se agregan como líneas '+'. */
export function diffTextSince(base: string | null, extension: string): string {
  const tracked = git(['diff', base ?? 'HEAD', '--', `*${extension}`]).stdout;
  const untracked = git(['ls-files', '--others', '--exclude-standard'])
    .stdout.split('\n')
    .map((f) => f.trim())
    .filter((f) => f.endsWith(extension) && fs.existsSync(f))
    .map((f) => fs.readFileSync(f, 'utf8').split('\n').map((l) => `+${l}`).join('\n'));
  return [tracked, ...untracked].join('\n');
}

/** Números de línea agregados o modificados en un archivo desde la base; `null` = archivo nuevo (todas sus líneas). */
export function changedLinesSince(base: string | null, file: string): Set<number> | null {
  const tracked = git(['ls-files', '--error-unmatch', file]).status === 0;
  if (!tracked) return null;
  const diff = git(['diff', '-U0', base ?? 'HEAD', '--', file]).stdout;
  if (base && git(['cat-file', '-e', `${base}:${file}`]).status !== 0) return null;
  const lines = new Set<number>();
  for (const hunk of diff.matchAll(/^@@ -\d+(?:,\d+)? \+(\d+)(?:,(\d+))? @@/gm)) {
    const start = Number(hunk[1]);
    const count = hunk[2] === undefined ? 1 : Number(hunk[2]);
    for (let i = 0; i < count; i++) lines.add(start + i);
  }
  return lines;
}

/** ¿Es un archivo de prueba (oráculo)? */
export function isTestFile(filePath: string): boolean {
  const p = filePath.replace(/\\/g, '/');
  return /(^|\/)SistemaEscolar\.[A-Za-z]+Tests\//.test(p) || /\.spec\.ts$/.test(p) || /(^|\/)e2e\//.test(p);
}

/** ¿Es código de producción de la app (no pruebas, no gobernanza)? */
export function isProductionFile(filePath: string): boolean {
  const p = filePath.replace(/\\/g, '/');
  if (isTestFile(p)) return false;
  if (p.startsWith(`${PATHS.backendDir}/`) && p.endsWith('.cs')) return !p.includes('/Migrations/');
  if (p.startsWith(`${PATHS.frontendApp}/`) && /\.(ts|html|scss)$/.test(p)) return true;
  return false;
}
