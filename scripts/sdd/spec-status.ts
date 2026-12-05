import { readActiveSpec, updateActiveSpec } from './spec-init';

function main() {
  const args = process.argv.slice(2);
  const setPhaseArg = args.find(a => a.startsWith('--set-phase='))?.split('=')[1];

  let spec = readActiveSpec();

  if (!spec) {
    console.log("NO_ACTIVE_SPEC: No active specification tracking found in .sdd/active_spec.json");
    process.exit(0);
  }

  if (setPhaseArg) {
    const newPhase = parseInt(setPhaseArg, 10);
    if (isNaN(newPhase) || newPhase < 0 || newPhase > 8) {
      console.error(`ERROR: Invalid phase '${setPhaseArg}'. Phase must be an integer between 0 and 8.`);
      process.exit(1);
    }
    spec = updateActiveSpec({ current_phase: newPhase });
    console.log(`OK: Phase updated to ${spec!.current_phase} (${spec!.phase_name}) for active spec '${spec!.slug}'`);
    process.exit(0);
  }

  console.log(`[ACTIVE SPEC STATUS]`);
  console.log(`  Slug:          ${spec.slug}`);
  console.log(`  Scope:         ${spec.scope}`);
  console.log(`  Phase:         ${spec.current_phase} (${spec.phase_name})`);
  console.log(`  Design File:   ${spec.design_file}`);
  console.log(`  Tasks File:    ${spec.tasks_file}`);
  console.log(`  Artifacts Dir: ${spec.artifacts_dir}`);
  console.log(`  QA Report:     ${spec.qa_report}`);
  console.log(`  Updated At:    ${spec.updated_at}`);
}

if (import.meta.main) {
  main();
}
