import path from 'node:path';
import { flag, parseArgs, PATHS, repoRoot, run } from './lib/common';

export type TestType = 'unit' | 'integration' | 'architecture' | 'all';
export type TestScope = 'backend' | 'frontend';

export interface TestCommand {
  cmd: string;
  args: string[];
  cwd: string;
}

export interface TestOptions {
  scope: TestScope;
  bc?: string;
  type: TestType;
  coverageDir?: string;
}

export const USAGE =
  'Uso: bun run test:scoped --bc=<Contexto> [--type=unit|integration|architecture|all] [--scope=backend|frontend] [--dry-run]';

/** Construye el comando acotado. Lanza Error si faltan parámetros obligatorios. */
export function buildTestCommand(opts: TestOptions, root: string = repoRoot()): TestCommand {
  if (opts.bc !== undefined && !/^[A-Za-z0-9_-]+$/.test(opts.bc)) {
    throw new Error(`[GOBERNANZA] test-scoped: --bc inválido '${opts.bc}'. Usa solo letras, números, '-' o '_'.`);
  }

  if (opts.scope === 'frontend') {
    const args = ['ng', 'test', '--watch=false'];
    if (opts.bc) args.push(`--include=src/app/**/${opts.bc}/**/*.spec.ts`);
    if (opts.coverageDir) args.push('--coverage');
    return { cmd: 'bunx', args, cwd: path.join(root, PATHS.frontendDir) };
  }

  if (opts.type === 'architecture') {
    return { cmd: 'dotnet', args: ['test', PATHS.architectureTests, '-nologo'], cwd: root };
  }
  if (!opts.bc) {
    throw new Error('[GOBERNANZA] test-scoped: --bc=<Contexto> es obligatorio en backend para no ejecutar toda la suite.');
  }
  const project =
    opts.type === 'integration' ? PATHS.integrationTests : opts.type === 'all' ? PATHS.backendSln : PATHS.unitTests;
  const args = ['test', project, '-nologo', '--filter', `FullyQualifiedName~.${opts.bc}.`];
  if (opts.coverageDir) args.push('--collect', 'XPlat Code Coverage', '--results-directory', opts.coverageDir);
  return { cmd: 'dotnet', args, cwd: root };
}

function main() {
  const args = parseArgs(process.argv.slice(2));
  const scope = (flag(args, 'scope') ?? 'backend') as TestScope;
  const type = (flag(args, 'type') ?? 'unit') as TestType;
  const bc = flag(args, 'bc');

  let command: TestCommand;
  try {
    command = buildTestCommand({ scope, bc, type, coverageDir: flag(args, 'coverage-dir') });
  } catch (error) {
    console.error((error as Error).message);
    console.error(USAGE);
    process.exit(1);
  }

  const printable = `${command.cmd} ${command.args.join(' ')}`;
  if (args.flags['dry-run']) {
    console.log(`[test-scoped] (dry-run) ${printable}  (cwd: ${path.relative(repoRoot(), command.cwd) || '.'})`);
    process.exit(0);
  }

  console.log(`[test-scoped] ${scope}/${type} contexto '${bc ?? 'todos'}': ${printable}`);
  const result = run(command.cmd, command.args, { cwd: command.cwd, inherit: true });
  console.log(result.status === 0 ? '[test-scoped] PASS' : '[test-scoped] FAIL');
  process.exit(result.status);
}

if (import.meta.main) {
  main();
}
