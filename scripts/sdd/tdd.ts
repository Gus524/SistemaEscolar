import { changedFilesSince, isTestFile, resolveBaseRef, run, sha256File } from './lib/common';
import { alteredOracles } from './phase-advance';
import { assertPhase, updateActiveSpec, type ActiveSpecState, type TddRecord } from './spec-init';
import { buildTestCommand, type TestScope } from './test-scoped';

export interface SuiteRun {
  scope: TestScope;
  passed: boolean;
  output: string;
}

/** Ejecuta las pruebas acotadas de la spec (backend, frontend o ambas). */
export function runScopedSuites(spec: ActiveSpecState): SuiteRun[] {
  const scopes: TestScope[] = spec.scope === 'fullstack' ? ['backend', 'frontend'] : [spec.scope as TestScope];
  return scopes.map((scope) => {
    const command = buildTestCommand({ scope, bc: spec.bc, type: 'unit' });
    const result = run(command.cmd, command.args, { cwd: command.cwd });
    return { scope, passed: result.status === 0, output: `${result.stdout}\n${result.stderr}` };
  });
}

/** Una corrida RED falla por compilación si el compilador reportó errores (CS#### o TS####). */
export function classifyFailure(output: string): 'compile' | 'assertion' {
  return /\berror (CS|TS)\d{4}\b/.test(output) ? 'compile' : 'assertion';
}

export function evaluateRed(runs: SuiteRun[], testFiles: string[]): { ok: boolean; message: string; failure?: 'compile' | 'assertion' } {
  if (testFiles.length === 0) {
    return { ok: false, message: 'No hay archivos de prueba nuevos o modificados en la tarea: escribe primero las pruebas RED.' };
  }
  const failing = runs.filter((r) => !r.passed);
  if (failing.length === 0) {
    return { ok: false, message: 'Las pruebas pasan: no es una fase RED válida. Las pruebas deben describir un comportamiento que todavía no existe.' };
  }
  const failure = classifyFailure(failing.map((r) => r.output).join('\n'));
  return { ok: true, failure, message: `RED válido (${failure === 'compile' ? 'falla de compilación por firma nueva' : 'falla de aserción'}).` };
}

export function evaluateGreen(record: TddRecord | undefined, runs: SuiteRun[], altered: string[]): { ok: boolean; message: string } {
  if (!record?.red_at) return { ok: false, message: "No hay fase RED registrada. Ejecuta primero 'bun run tdd:red'." };
  if (altered.length > 0) return { ok: false, message: `Se modificaron oráculos de prueba después de RED: ${altered.join(', ')}. Restáuralos: el implementador no puede tocarlos.` };
  const failing = runs.filter((r) => !r.passed);
  if (failing.length > 0) return { ok: false, message: `Las pruebas siguen en rojo (${failing.map((r) => r.scope).join(', ')}).` };
  return { ok: true, message: 'GREEN válido: pruebas en verde y oráculos intactos.' };
}

function tail(output: string, lines = 25): string {
  return output.split('\n').filter((l) => l.trim()).slice(-lines).join('\n');
}

function red() {
  const spec = assertPhase(2, 'tdd:red');
  if (spec.tdd?.green_at) {
    console.error("[tdd:red] GREEN ya está registrado. Para rehacer RED, retrocede: bun run phase:advance --from=2 --to=1 --reason=\"...\"");
    process.exit(1);
  }
  const base = resolveBaseRef(undefined, spec.base_commit ?? undefined);
  const testFiles = changedFilesSince(base).filter((f) => f.status !== 'D' && isTestFile(f.path)).map((f) => f.path);
  const runs = runScopedSuites(spec);
  const verdict = evaluateRed(runs, testFiles);
  for (const r of runs) console.log(`--- ${r.scope} ---\n${tail(r.output)}`);
  if (!verdict.ok) {
    console.error(`[tdd:red] ${verdict.message}`);
    process.exit(1);
  }
  const oracles = Object.fromEntries(testFiles.map((f) => [f, sha256File(f)!]));
  updateActiveSpec({ tdd: { red_at: new Date().toISOString(), red_failure: verdict.failure, oracles } });
  console.log(`[tdd:red] ${verdict.message} Oráculos bloqueados (${testFiles.length}): ${testFiles.join(', ')}`);
}

function green() {
  const spec = assertPhase(2, 'tdd:green');
  const altered = spec.tdd ? alteredOracles(spec.tdd.oracles) : [];
  const runs = spec.tdd?.red_at && altered.length === 0 ? runScopedSuites(spec) : [];
  const verdict = evaluateGreen(spec.tdd, runs, altered);
  for (const r of runs) console.log(`--- ${r.scope} ---\n${tail(r.output)}`);
  if (!verdict.ok) {
    console.error(`[tdd:green] ${verdict.message}`);
    process.exit(1);
  }
  updateActiveSpec({ tdd: { ...spec.tdd!, green_at: new Date().toISOString() } });
  console.log(`[tdd:green] ${verdict.message} Siguiente: bun run phase:advance --from=2 --to=3`);
}

if (import.meta.main) {
  const step = process.argv[2];
  if (step === 'red') red();
  else if (step === 'green') green();
  else {
    console.error('Uso: bun run tdd:red | bun run tdd:green');
    process.exit(1);
  }
}
