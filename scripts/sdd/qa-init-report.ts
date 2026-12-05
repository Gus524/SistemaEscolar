import fs from 'node:fs';
import path from 'node:path';
import { changedFilesSince, flag, parseArgs, resolveBaseRef, run } from './lib/common';
import { alteredOracles } from './phase-advance';
import { runCoverage } from './qa-global-coverage';
import { buildTestCommand } from './test-scoped';
import { assertPhase, resolveStatePath, updateActiveSpec, type ActiveSpecState, type QaRecord } from './spec-init';
import { checkFrontendInvariants } from './verify-frontend-invariants';

export type Check = QaRecord['checks'][number];

/** Verificaciones automáticas de la Fase 3. Cada una es determinista y no depende del LLM. */
export function automatedChecks(spec: ActiveSpecState, threshold: number): Check[] {
  const checks: Check[] = [];

  for (const r of runCoverage(spec.scope, threshold)) {
    checks.push({ name: `Pruebas y cobertura (${r.scope})`, result: r.result, detail: `${r.coverage_pct ?? 'N/A'}% vs ${r.threshold}% · ${r.detail}` });
  }

  if (spec.scope !== 'frontend') {
    const arch = buildTestCommand({ scope: 'backend', type: 'architecture' });
    const result = run(arch.cmd, arch.args, { cwd: arch.cwd });
    const failures = `${result.stdout}`.split('\n').filter((l) => /^\s+Failed /.test(l)).map((l) => l.trim());
    checks.push({
      name: 'Pruebas de arquitectura (regla de dependencia, IgnoreQueryFilters)',
      result: result.status === 0 ? 'PASS' : 'FAIL',
      detail: result.status === 0 ? 'Sin violaciones.' : failures.join('; ') || 'Fallo al compilar o ejecutar SistemaEscolar.ArchitectureTests.',
    });
  }

  const oracles = spec.tdd?.oracles ?? {};
  const altered = alteredOracles(oracles);
  checks.push({
    name: 'Integridad de los oráculos RED',
    result: Object.keys(oracles).length === 0 ? 'N/A' : altered.length === 0 ? 'PASS' : 'FAIL',
    detail: altered.length === 0 ? `${Object.keys(oracles).length} prueba(s) sin cambios desde RED.` : `Modificadas: ${altered.join(', ')}`,
  });

  const lint = run('bun', ['run', 'scripts/agent-lint/index.ts']);
  checks.push({ name: 'Linter de gobernanza (lint:agents)', result: lint.status === 0 ? 'PASS' : 'FAIL', detail: lint.status === 0 ? 'Sin violaciones.' : lint.stderr.split('\n').slice(0, 6).join(' ') });

  if (spec.scope !== 'backend') {
    const base = resolveBaseRef(undefined, spec.base_commit ?? undefined);
    const files = changedFilesSince(base).filter((f) => f.status !== 'D').map((f) => f.path);
    const violations = checkFrontendInvariants(files, {
      exists: (rel) => fs.existsSync(rel),
      read: (rel) => (fs.existsSync(rel) ? fs.readFileSync(rel, 'utf8') : null),
    });
    checks.push({
      name: 'Invariantes del frontend',
      result: violations.length === 0 ? 'PASS' : 'FAIL',
      detail: violations.length === 0 ? 'Sin violaciones.' : violations.map((v) => `[${v.rule}] ${v.file}`).join('; '),
    });
  }

  return checks;
}

export function renderReport(spec: ActiveSpecState, checks: Check[]): string {
  const automated = checks.every((c) => c.result !== 'FAIL') ? 'PASS' : 'FAIL';
  const row = (c: Check) => `| ${c.name} | ${c.result} | ${c.detail.replace(/\|/g, '/')} |`;
  const backend = spec.scope !== 'frontend';
  const frontend = spec.scope !== 'backend';
  return [
    `# Reporte QA: ${spec.slug}`,
    `- **Fecha:** ${new Date().toISOString().split('T')[0]}`,
    `- **Alcance:** ${spec.scope}`,
    `- **Contexto:** ${spec.bc ?? 'N/A'}`,
    '',
    '## Verificaciones automáticas',
    '',
    '_Generadas por `bun run qa:init-report`. No las edites: la compuerta de fase lee el resultado guardado en `.sdd/`._',
    '',
    '| Verificación | Resultado | Detalle |',
    '|---|---|---|',
    ...checks.map(row),
    '',
    `RESULTADO_AUTOMATICO: ${automated}`,
    '',
    '## Auditoría cualitativa (agente QA)',
    '',
    '_Cambia cada `[PENDIENTE]` por `[PASSED]`, `[FAILED]` o `[N/A]` y agrega una nota breve._',
    '',
    '- [PENDIENTE] Cada invariante y criterio de `intent.md` tiene al menos una prueba.',
    '- [PENDIENTE] Lenguaje Ubicuo respetado en nombres de clases, métodos y modelos.',
    ...(backend
      ? [
          '- [PENDIENTE] Las reglas de negocio viven en el agregado; los handlers solo orquestan.',
          '- [PENDIENTE] Política de errores del backend respetada.',
        ]
      : []),
    ...(frontend
      ? [
          '- [PENDIENTE] Separación contenedor/presentacional y barriles respetados.',
          '- [PENDIENTE] HTML semántico y accesibilidad mínima.',
        ]
      : []),
    '',
    '## Notas del agente QA',
    '',
    '',
    'status: PENDING',
    '',
  ].join('\n');
}

function main() {
  const spec = assertPhase(3, 'qa:init-report');
  const args = parseArgs(process.argv.slice(2));
  const threshold = Number(flag(args, 'threshold') ?? '80');

  const checks = automatedChecks(spec, threshold);
  const automated: QaRecord['automated'] = checks.every((c) => c.result !== 'FAIL') ? 'PASS' : 'FAIL';
  const reportPath = resolveStatePath(spec.qa_report);
  fs.mkdirSync(path.dirname(reportPath), { recursive: true });
  fs.writeFileSync(reportPath, renderReport(spec, checks), 'utf8');
  updateActiveSpec({ qa: { automated, checks, generated_at: new Date().toISOString() } });

  for (const c of checks) console.log(`[qa:init-report] ${c.result.padEnd(4)} ${c.name}`);
  console.log(`[qa:init-report] Reporte: ${spec.qa_report} | Resultado automático: ${automated}`);
  if (automated === 'FAIL') {
    console.log("[qa:init-report] Hay verificaciones en rojo: vuelve a GREEN con 'bun run phase:advance --from=3 --to=2 --reason=\"...\"'.");
    process.exit(1);
  }
  console.log('[qa:init-report] Siguiente: el agente QA completa la auditoría cualitativa y pone status: PASSED o FAILED.');
}

if (import.meta.main) {
  main();
}
