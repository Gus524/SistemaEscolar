import { PHASE_NAMES, readActiveSpec } from './spec-init';

const NEXT_STEP: Record<number, string> = {
  0: "bun run context:extract --target=<archivo semilla> --budget=8000 --write  →  bun run phase:advance --from=0 --to=1",
  1: "explorer-report.md + intent.md → aprobación humana en chat ('bun run odd:approve' vía ask) → bun run phase:advance --from=1 --to=2",
  2: 'pruebas RED → bun run tdd:red → implementación GREEN → bun run tdd:green → bun run phase:advance --from=2 --to=3',
  3: 'bun run qa:init-report → auditoría QA (status: PASSED) → bun run phase:advance --from=3 --to=4',
  4: 'bun run adr:check → ADR si aplica → bun run spec:archive → PR para revisión humana',
};

function main() {
  const spec = readActiveSpec();
  if (!spec) {
    console.log('NO_ACTIVE_SPEC: no hay ninguna spec activa en .sdd/active_spec.json');
    return;
  }

  console.log('[ACTIVE SPEC STATUS]');
  console.log(`  Slug:         ${spec.slug}`);
  console.log(`  Alcance:      ${spec.scope}`);
  console.log(`  Contexto:     ${spec.bc ?? 'N/A'}`);
  console.log(`  Fase:         ${spec.current_phase} (${PHASE_NAMES[spec.current_phase]})`);
  console.log(`  Commit base:  ${spec.base_commit ?? 'N/A'}`);
  console.log(`  Intent:       ${spec.intent_file} ${spec.intent_approval ? `(aprobado ${spec.intent_approval.approved_at})` : '(sin aprobar)'}`);
  console.log(`  TDD:          RED ${spec.tdd?.red_at ? '✔' : '—'} | GREEN ${spec.tdd?.green_at ? '✔' : '—'} | oráculos: ${Object.keys(spec.tdd?.oracles ?? {}).length}`);
  console.log(`  QA:           ${spec.qa?.automated ?? '—'}`);
  console.log(`  Actualizada:  ${spec.updated_at}`);
  console.log(`  Siguiente:    ${NEXT_STEP[spec.current_phase] ?? '—'}`);
}

if (import.meta.main) {
  main();
}
