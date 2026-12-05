import fs from 'node:fs';
import path from 'node:path';
import { changedFilesSince, flag, parseArgs, PATHS, resolveBaseRef, stateRoot, type ChangedFile } from './lib/common';
import { checkRepository, formatReport, type ImpactReport } from './detect-arch-impact';
import { assertPhase, getActiveSpecPath, resolveStatePath } from './spec-init';
import { readTelemetry } from './lib/telemetry';
import { contextFiles, renderSummary, summarize } from './telemetry-report';
import { validateArtifactContent } from './verify-artifact';

export const MIN_NO_ADR_REASON = 15;

export interface AdrGateResult {
  ok: boolean;
  adrFiles: string[];
  message: string;
}

/**
 * Compuerta de ADR: si el dictamen es ADR_REQUIRED, exige un ADR nuevo o modificado en la tarea,
 * con formato válido y referenciado en el índice; o una justificación humana explícita.
 */
export function checkAdrGate(
  report: ImpactReport,
  changed: ChangedFile[],
  readFile: (rel: string) => string | null,
  noAdrReason?: string,
): AdrGateResult {
  if (report.verdict === 'ADR_OPTIONAL') return { ok: true, adrFiles: [], message: 'ADR opcional: no hay señales de impacto arquitectónico.' };

  const candidates = changed
    .filter((f) => f.status !== 'D' && new RegExp(`^${PATHS.adrDir}/ADR-\\d+[^/]*\\.md$`).test(f.path))
    .map((f) => f.path);
  const index = readFile(`${PATHS.adrDir}/README.md`) ?? '';
  const valid = candidates.filter((file) => {
    const content = readFile(file);
    return content !== null && validateArtifactContent(content, 'adr', file).valid && index.includes(path.basename(file));
  });

  if (valid.length > 0) return { ok: true, adrFiles: valid, message: `ADR registrado: ${valid.join(', ')}` };
  if (noAdrReason && noAdrReason.trim().length >= MIN_NO_ADR_REASON) {
    return { ok: true, adrFiles: [], message: `Sin ADR por decisión humana: ${noAdrReason.trim()}` };
  }
  const detail =
    candidates.length > 0
      ? `Hay ADRs modificados (${candidates.join(', ')}) pero ninguno es válido y está referenciado en ${PATHS.adrDir}/README.md.`
      : `No hay ningún ADR nuevo o modificado en ${PATHS.adrDir}/.`;
  return {
    ok: false,
    adrFiles: [],
    message: `${detail} Crea el ADR o, si una persona decide que no aplica, usa --no-adr-reason="<justificación>".`,
  };
}

function main() {
  const spec = assertPhase(4, 'spec:archive');
  const args = parseArgs(process.argv.slice(2));

  const report = checkRepository(flag(args, 'base'));
  console.log(formatReport(report));

  const base = resolveBaseRef(flag(args, 'base'), spec.base_commit ?? undefined);
  const gate = checkAdrGate(report, changedFilesSince(base), (rel) => (fs.existsSync(rel) ? fs.readFileSync(rel, 'utf8') : null), flag(args, 'no-adr-reason'));
  if (!gate.ok) {
    console.error(`[COMPUERTA] spec:archive bloqueado: ${gate.message}`);
    process.exit(1);
  }
  console.log(`[spec:archive] ${gate.message}`);

  const specDir = resolveStatePath(spec.spec_dir);
  const contextPath = resolveStatePath(spec.context_file);
  const context = fs.existsSync(contextPath) ? contextFiles(fs.readFileSync(contextPath, 'utf8')) : null;
  fs.mkdirSync(resolveStatePath(spec.reports_dir), { recursive: true });
  fs.writeFileSync(
    path.join(resolveStatePath(spec.reports_dir), 'telemetry.md'),
    renderSummary(spec.slug, summarize(readTelemetry().filter((e) => e.spec === spec.slug), context)),
    'utf8',
  );
  const today = new Date().toISOString().split('T')[0];
  const destination = path.join(stateRoot(), 'specs', 'archive', `${today}-${spec.slug}`);
  fs.mkdirSync(path.dirname(destination), { recursive: true });
  if (fs.existsSync(specDir)) {
    fs.cpSync(specDir, destination, { recursive: true });
    fs.rmSync(specDir, { recursive: true, force: true });
  } else {
    fs.mkdirSync(destination, { recursive: true });
  }
  fs.writeFileSync(
    path.join(destination, 'archive-meta.json'),
    JSON.stringify(
      {
        slug: spec.slug,
        archived_at: new Date().toISOString(),
        verdict: report.verdict,
        signals: report.signals.map((s) => s.id),
        adr_files: gate.adrFiles,
        no_adr_reason: gate.adrFiles.length === 0 && report.verdict === 'ADR_REQUIRED' ? flag(args, 'no-adr-reason') : undefined,
        history: spec.history,
        tdd: spec.tdd,
        qa: spec.qa,
      },
      null,
      2,
    ),
    'utf8',
  );
  fs.rmSync(getActiveSpecPath(), { force: true });

  console.log(`[spec:archive] OK: spec archivada en ${path.relative(process.cwd(), destination)}. Estado: NO_ACTIVE_SPEC.`);
  console.log('[spec:archive] Siguiente: commit de los artefactos y PR para revisión humana (aprobación 2). Nunca fusiones tú.');
}

if (import.meta.main) {
  main();
}
