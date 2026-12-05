import fs from 'node:fs';
import path from 'node:path';
import { changedFilesSince, flag, isProductionFile, parseArgs, PATHS, resolveBaseRef, run, stateRoot } from './lib/common';
import { readActiveSpec } from './spec-init';
import { buildTestCommand } from './test-scoped';

export interface FileCoverage {
  filename: string;
  coverable: number;
  covered: number;
}

export interface ChangedCoverage {
  files: { path: string; coverable: number; covered: number; pct: number }[];
  coverable: number;
  covered: number;
  pct: number | null;
}

export interface CoverageResult {
  scope: string;
  tests: 'PASS' | 'FAIL';
  coverage_pct: number | null;
  threshold: number;
  result: 'PASS' | 'FAIL';
  detail: string;
}

/** Lee un reporte Cobertura y agrega por archivo (unión de líneas, sin duplicar las de métodos). */
export function parseCobertura(xml: string): { sources: string[]; files: FileCoverage[] } {
  const sources = [...xml.matchAll(/<source>([^<]*)<\/source>/g)].map((m) => m[1].trim());
  const lines = new Map<string, Map<number, boolean>>();
  for (const cls of xml.matchAll(/<class\b[^>]*\bfilename="([^"]+)"[^>]*>([\s\S]*?)<\/class>/g)) {
    const filename = cls[1].replace(/\\/g, '/');
    const perFile = lines.get(filename) ?? new Map<number, boolean>();
    for (const line of cls[2].matchAll(/<line\b[^>]*\bnumber="(\d+)"[^>]*\bhits="(\d+)"/g)) {
      const number = Number(line[1]);
      perFile.set(number, (perFile.get(number) ?? false) || Number(line[2]) > 0);
    }
    lines.set(filename, perFile);
  }
  const files = [...lines.entries()].map(([filename, perFile]) => ({
    filename,
    coverable: perFile.size,
    covered: [...perFile.values()].filter(Boolean).length,
  }));
  return { sources, files };
}

/** Cobertura de los archivos de producción cambiados. `null` si ninguno tiene líneas ejecutables. */
export function computeChangedCoverage(report: { sources: string[]; files: FileCoverage[] }, changed: string[], root: string): ChangedCoverage {
  const result: ChangedCoverage = { files: [], coverable: 0, covered: 0, pct: null };
  for (const rel of changed) {
    const abs = path.resolve(root, rel).replace(/\\/g, '/');
    const match = report.files.find((f) => {
      const candidates = [f.filename, ...report.sources.map((s) => path.join(s, f.filename).replace(/\\/g, '/'))];
      return candidates.some((c) => c === abs || c.endsWith(`/${rel}`) || rel.endsWith(c.replace(/^\/+/, '')));
    });
    if (!match || match.coverable === 0) continue;
    result.files.push({ path: rel, coverable: match.coverable, covered: match.covered, pct: (100 * match.covered) / match.coverable });
    result.coverable += match.coverable;
    result.covered += match.covered;
  }
  if (result.coverable > 0) result.pct = (100 * result.covered) / result.coverable;
  return result;
}

function findCoberturaFiles(dir: string): string[] {
  if (!fs.existsSync(dir)) return [];
  return fs.readdirSync(dir, { recursive: true, encoding: 'utf8' })
    .filter((f) => f.endsWith('coverage.cobertura.xml'))
    .map((f) => path.join(dir, f));
}

function backendCoverage(threshold: number, changed: string[]): CoverageResult {
  const resultsDir = path.join(stateRoot(), '.sdd', 'coverage', `${Date.now()}`);
  const tests = run('dotnet', ['test', PATHS.unitTests, '-nologo', '--collect', 'XPlat Code Coverage', '--results-directory', resultsDir], { inherit: true });
  if (tests.status !== 0) {
    return { scope: 'backend', tests: 'FAIL', coverage_pct: null, threshold, result: 'FAIL', detail: 'Pruebas unitarias del backend en rojo.' };
  }
  const reports = findCoberturaFiles(resultsDir).map((f) => parseCobertura(fs.readFileSync(f, 'utf8')));
  const merged = { sources: reports.flatMap((r) => r.sources), files: reports.flatMap((r) => r.files) };
  const backendChanged = changed.filter((f) => f.startsWith(`${PATHS.backendDir}/`));
  const coverage = computeChangedCoverage(merged, backendChanged, process.cwd());
  if (coverage.pct === null) {
    return { scope: 'backend', tests: 'PASS', coverage_pct: null, threshold, result: 'PASS', detail: 'Sin código de producción del backend con líneas ejecutables modificado (N/A).' };
  }
  const detail = coverage.files.map((f) => `${f.path}: ${f.pct.toFixed(1)}% (${f.covered}/${f.coverable})`).join('; ');
  return {
    scope: 'backend',
    tests: 'PASS',
    coverage_pct: Number(coverage.pct.toFixed(1)),
    threshold,
    result: coverage.pct >= threshold ? 'PASS' : 'FAIL',
    detail,
  };
}

function frontendTests(threshold: number): CoverageResult {
  const command = buildTestCommand({ scope: 'frontend', type: 'unit' });
  const tests = run(command.cmd, command.args, { cwd: command.cwd, inherit: true });
  return {
    scope: 'frontend',
    tests: tests.status === 0 ? 'PASS' : 'FAIL',
    coverage_pct: null,
    threshold,
    result: tests.status === 0 ? 'PASS' : 'FAIL',
    detail: 'Cobertura de frontend no disponible: el proyecto no instala @vitest/coverage-v8 (solo se exige que las pruebas pasen).',
  };
}

export function runCoverage(scope: string, threshold: number, base?: string): CoverageResult[] {
  const spec = readActiveSpec();
  const baseRef = resolveBaseRef(base, spec?.base_commit ?? undefined);
  const changed = changedFilesSince(baseRef).filter((f) => f.status !== 'D' && isProductionFile(f.path)).map((f) => f.path);
  const results: CoverageResult[] = [];
  if (scope === 'backend' || scope === 'fullstack') results.push(backendCoverage(threshold, changed));
  if (scope === 'frontend' || scope === 'fullstack') results.push(frontendTests(threshold));
  return results;
}

function main() {
  const args = parseArgs(process.argv.slice(2));
  const scope = flag(args, 'scope') ?? readActiveSpec()?.scope ?? 'backend';
  const threshold = Number(flag(args, 'threshold') ?? '80');
  const results = runCoverage(scope, threshold, flag(args, 'base'));
  for (const r of results) {
    console.log(`[qa:coverage] ${r.scope}: pruebas ${r.tests} | cobertura del código modificado ${r.coverage_pct ?? 'N/A'}% (umbral ${r.threshold}%) → ${r.result}`);
    console.log(`[qa:coverage]   ${r.detail}`);
  }
  console.log(`QA_COVERAGE_RESULT ${JSON.stringify(results)}`);
  process.exit(results.every((r) => r.result === 'PASS') ? 0 : 1);
}

if (import.meta.main) {
  main();
}
