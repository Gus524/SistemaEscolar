import fs from 'node:fs';
import { flag, parseArgs, sha256File } from './lib/common';
import { LAST_PHASE, PHASE_NAMES, readActiveSpec, resolveStatePath, writeActiveSpec, type ActiveSpecState } from './spec-init';
import { verifyArtifactFile } from './verify-artifact';

export interface GateResult {
  ok: boolean;
  errors: string[];
}

/** Oráculos (pruebas RED) cuya huella ya no coincide o que desaparecieron. */
export function alteredOracles(oracles: Record<string, string>): string[] {
  return Object.entries(oracles)
    .filter(([file, hash]) => sha256File(file) !== hash)
    .map(([file]) => file);
}

/** Verifica la compuerta para pasar de `from` a `from + 1`. */
export function checkGate(spec: ActiveSpecState, from: number): GateResult {
  const errors: string[] = [];
  switch (from) {
    case 0:
      if (!fs.existsSync(resolveStatePath(spec.context_file))) {
        errors.push(`Falta ${spec.context_file}. Ejecuta 'bun run context:extract --target=<archivo semilla> --write'.`);
      }
      break;
    case 1: {
      for (const alias of ['explorer', 'intent'] as const) {
        const result = verifyArtifactFile(alias);
        if (!result.valid) errors.push(result.error!);
      }
      const approval = spec.intent_approval;
      const current = sha256File(resolveStatePath(spec.intent_file));
      if (!approval) {
        errors.push("Falta la aprobación humana 1: muestra intent.md, obtén confirmación del desarrollador y ejecuta 'bun run odd:approve' (con confirmación ask).");
      } else if (approval.sha256 !== current) {
        errors.push("intent.md cambió después de aprobarse. Vuelve a mostrarlo al desarrollador y confirma de nuevo con 'bun run odd:approve'.");
      }
      break;
    }
    case 2: {
      const tdd = spec.tdd;
      if (!tdd?.red_at) errors.push("No hay fase RED registrada. Ejecuta 'bun run tdd:red'.");
      if (!tdd?.green_at) errors.push("No hay fase GREEN registrada. Ejecuta 'bun run tdd:green'.");
      if (tdd) {
        const altered = alteredOracles(tdd.oracles);
        if (altered.length > 0) errors.push(`Oráculos de prueba modificados después de RED: ${altered.join(', ')}`);
      }
      break;
    }
    case 3: {
      if (spec.qa?.automated !== 'PASS') {
        errors.push("Las verificaciones automáticas de la Fase 3 no están en verde. Ejecuta 'bun run qa:init-report'.");
      }
      const report = verifyArtifactFile('qa');
      if (!report.valid) errors.push(report.error!);
      break;
    }
    default:
      errors.push(`La Fase ${from} es la última: la tarea se cierra con 'bun run spec:archive'.`);
  }
  return { ok: errors.length === 0, errors };
}

/** Limpia los registros que pierden validez al volver a una fase anterior. */
export function rewindState(spec: ActiveSpecState, to: number): ActiveSpecState {
  const next = { ...spec };
  if (to <= 3) delete next.qa;
  if (to <= 2 && next.tdd) next.tdd = { ...next.tdd, green_at: undefined };
  if (to <= 1) {
    delete next.tdd;
    delete next.intent_approval;
  }
  return next;
}

function main() {
  const args = parseArgs(process.argv.slice(2));
  const from = Number(flag(args, 'from'));
  const to = Number(flag(args, 'to'));
  const reason = flag(args, 'reason');

  if (!Number.isInteger(from) || !Number.isInteger(to)) {
    console.error('Uso: bun run phase:advance --from=<N> --to=<N+1>   |   retroceso: --from=<N> --to=<M<N> --reason="<motivo>"');
    process.exit(1);
  }

  const spec = readActiveSpec();
  if (!spec) {
    console.error('[GOBERNANZA] phase:advance: no hay spec activa.');
    process.exit(1);
  }
  if (spec.current_phase !== from) {
    console.error(`[GOBERNANZA] phase:advance: la spec está en la Fase ${spec.current_phase} (${spec.phase_name}), no en la ${from}.`);
    process.exit(1);
  }

  const history = [...(spec.history ?? []), { at: new Date().toISOString(), from, to, reason }];

  if (to < from) {
    if (!reason || reason.trim().length < 10) {
      console.error('[GOBERNANZA] phase:advance: un retroceso requiere --reason="<motivo de al menos 10 caracteres>".');
      process.exit(1);
    }
    const updated = writeActiveSpec({ ...rewindState(spec, to), current_phase: to, history });
    console.log(`[OK] Retroceso: Fase ${from} -> Fase ${to} (${updated.phase_name}). Motivo: ${reason}`);
    return;
  }

  if (to !== from + 1 || to > LAST_PHASE) {
    console.error(`[GOBERNANZA] phase:advance: no se pueden saltar fases (${from} -> ${to}). Avanza de una en una hasta la ${LAST_PHASE}.`);
    process.exit(1);
  }

  const gate = checkGate(spec, from);
  if (!gate.ok) {
    console.error(`[COMPUERTA] No se puede pasar de la Fase ${from} a la ${to} (${PHASE_NAMES[to]}):`);
    for (const error of gate.errors) console.error(`  - ${error}`);
    process.exit(1);
  }

  const updated = writeActiveSpec({ ...spec, current_phase: to, history });
  console.log(`[OK] Fase ${from} -> Fase ${to} (${updated.phase_name}).`);
}

if (import.meta.main) {
  main();
}
