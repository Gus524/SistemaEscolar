import fs from 'node:fs';
import os from 'node:os';
import { sha256 } from './lib/common';
import { readActiveSpec, resolveStatePath, updateActiveSpec, type ActiveSpecState, type IntentApproval } from './spec-init';
import { verifyArtifactFile } from './verify-artifact';

/**
 * Aprobación humana 1 (HITL 1).
 * Pensada para confirmarse directamente en el chat mediante el prompt `ask` nativo del cliente CLI
 * (o ejecutarse en terminal sin fricción):
 *  - exige spec activa en Fase 1 e `intent.md` válido,
 *  - guarda la huella SHA-256 de `intent.md`: si el archivo cambia después, la aprobación deja de valer.
 */
export function buildApproval(spec: ActiveSpecState, intentContent: string, now = new Date()): IntentApproval & { approved_by: string } {
  if (spec.current_phase !== 1) throw new Error(`La spec está en la Fase ${spec.current_phase}; la aprobación 1 ocurre en la Fase 1.`);
  let user = 'desconocido';
  try {
    user = os.userInfo().username;
  } catch {
    /* sin usuario del sistema */
  }
  return { sha256: sha256(intentContent), approved_at: now.toISOString(), approved_by: user };
}

function main() {
  const spec = readActiveSpec();
  if (!spec) {
    console.error('[odd:approve] No hay spec activa.');
    process.exit(1);
  }

  const check = verifyArtifactFile('intent');
  if (!check.valid) {
    console.error(`[odd:approve] intent.md no es válido todavía: ${check.error}`);
    process.exit(1);
  }

  const intentPath = resolveStatePath(spec.intent_file);
  const content = fs.readFileSync(intentPath, 'utf8');
  let approval: ReturnType<typeof buildApproval>;
  try {
    approval = buildApproval(spec, content);
  } catch (error) {
    console.error(`[odd:approve] ${(error as Error).message}`);
    process.exit(1);
  }

  updateActiveSpec({ intent_approval: approval });
  console.log(`[odd:approve] Aprobado (${spec.slug}) por ${approval.approved_by}. Huella ${approval.sha256.slice(0, 12)}…`);
  console.log('[odd:approve] Siguiente: bun run phase:advance --from=1 --to=2');
}

if (import.meta.main) {
  main();
}
