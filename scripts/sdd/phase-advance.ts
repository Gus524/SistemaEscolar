import fs from 'node:fs';
import path from 'node:path';
import { readActiveSpec, updateActiveSpec } from './spec-init';
import { execSync } from 'node:child_process';

function main() {
  const args = process.argv.slice(2);
  const fromArg = args.find(a => a.startsWith('--from='))?.split('=')[1];
  const toArg = args.find(a => a.startsWith('--to='))?.split('=')[1];
  const selectionArg = args.find(a => a.startsWith('--user-selection='))?.split('=')[1];

  if (!fromArg || !toArg) {
    console.error("Usage: bun run phase:advance --from=<N> --to=<N+1> [--user-selection=\"1. Proceed\"]");
    process.exit(1);
  }

  const fromPhase = parseInt(fromArg, 10);
  const toPhase = parseInt(toArg, 10);

  if (toPhase !== fromPhase + 1) {
    console.error(`[GOVERNANCE BREACH] phase:advance failed: Cannot skip phases (${fromPhase} -> ${toPhase}). Must advance exactly 1 phase at a time.`);
    process.exit(1);
  }

  const activeSpec = readActiveSpec();
  if (!activeSpec) {
    console.error("[GOVERNANCE ERROR] phase:advance failed: No active spec found in .sdd/active_spec.json.");
    process.exit(1);
  }

  if (activeSpec.current_phase !== fromPhase) {
    console.error(`[GOVERNANCE BREACH] phase:advance failed: Spec is currently at Phase ${activeSpec.current_phase} (${activeSpec.phase_name}), but --from=${fromPhase} was passed.`);
    process.exit(1);
  }

  // Mandatory ask_question user confirmation check for phases 1..7
  if (fromPhase >= 1 && fromPhase <= 7 && !selectionArg) {
    console.error(`[GOVERNANCE BREACH] phase:advance failed: Advancing from Phase ${fromPhase} to ${toPhase} REQUIRES developer confirmation via ask_question.`);
    console.error(`Please pass --user-selection="<selected-option-text>".`);
    process.exit(1);
  }

  // Phase-specific automated artifact verifications before advancing
  if (fromPhase === 1 && toPhase === 2) {
    console.log("[PHASE GATE] Validating explorer report artifact before Phase 2 Trade-Offs...");
    const explorerReportPath = path.resolve(process.cwd(), activeSpec.explorer_report);
    if (!fs.existsSync(explorerReportPath)) {
      console.error(`[PHASE GATE ERROR] Cannot advance to Phase 2: Explorer report '${activeSpec.explorer_report}' was not found.`);
      process.exit(1);
    }
  }

  if (fromPhase === 4 && toPhase === 5) {
    console.log("[PHASE GATE] Validating design spec artifact before Phase 5 Chunks...");
    try {
      execSync(`bun run verify:artifact design`, { stdio: 'inherit' });
    } catch (err) {
      console.error(`[PHASE GATE ERROR] Cannot advance to Phase 5: 'verify:artifact design' failed.`);
      process.exit(1);
    }
  }

  if (fromPhase === 5 && toPhase === 6) {
    console.log("[PHASE GATE] Validating task chunk execution manifests before Phase 6 QA...");
    const manifestsDirPath = path.resolve(process.cwd(), activeSpec.manifests_dir);
    if (!fs.existsSync(manifestsDirPath) || fs.readdirSync(manifestsDirPath).length === 0) {
      console.error(`[PHASE GATE ERROR] Cannot advance to Phase 6: No chunk manifests found in '${activeSpec.manifests_dir}'.`);
      process.exit(1);
    }
  }

  if (fromPhase === 6 && toPhase === 7) {
    console.log("[PHASE GATE] Running mandatory QA Report verification...");
    try {
      execSync(`bun run verify:artifact qa`, { stdio: 'inherit' });
    } catch (err) {
      console.error(`[PHASE GATE ERROR] Cannot advance to Phase 7: 'verify:artifact qa' failed.`);
      process.exit(1);
    }
  }

  const updated = updateActiveSpec({
    current_phase: toPhase,
    phase_confirmed: true,
    confirmed_phase: fromPhase,
    last_user_selection: selectionArg
  });

  console.log(`[OK] SDD State Machine Advanced: Phase ${fromPhase} -> Phase ${toPhase} (${updated?.phase_name}). User Selection: '${selectionArg || 'N/A'}' recorded.`);
}

main();
