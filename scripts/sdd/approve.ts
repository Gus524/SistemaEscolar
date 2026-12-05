import fs from 'node:fs';
import os from 'node:os';
import readline from 'node:readline/promises';
import { sha256 } from './lib/common';
import { readActiveSpec, resolveStatePath, updateActiveSpec, type ActiveSpecState, type IntentApproval } from './spec-init';
import { sectionBody, verifyArtifactFile } from './verify-artifact';

/**
 * Aprobación humana 1. La ejecuta el desarrollador en SU terminal:
 *  - exige una terminal interactiva (los agentes ejecutan comandos sin TTY),
 *  - el hook de seguridad bloquea este comando para los agentes,
 *  - guarda la huella de intent.md: si cambia después, la aprobación deja de valer.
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

async function main() {
  const spec = readActiveSpec();
  if (!spec) {
    console.error('[odd:approve] No hay spec activa.');
    process.exit(1);
  }
  if (!process.stdin.isTTY || !process.stdout.isTTY) {
    console.error('[odd:approve] Rechazado: la aprobación humana requiere una terminal interactiva. Ejecútalo tú, no el agente.');
    process.exit(1);
  }
  const intentPath = resolveStatePath(spec.intent_file);
  const check = verifyArtifactFile('intent');
  if (!check.valid) {
    console.error(`[odd:approve] intent.md no es válido todavía: ${check.error}`);
    process.exit(1);
  }

  const content = fs.readFileSync(intentPath, 'utf8');
  let approval: ReturnType<typeof buildApproval>;
  try {
    approval = buildApproval(spec, content);
  } catch (error) {
    console.error(`[odd:approve] ${(error as Error).message}`);
    process.exit(1);
  }

  console.log(`\n=== Aprobación humana 1: ${spec.slug} ===`);
  console.log(`Archivo: ${spec.intent_file}`);
  console.log(`Objetivo:\n${(sectionBody(content, /objetivo/i) ?? '').trim()}`);
  console.log(`\nCriterios de aceptación:\n${(sectionBody(content, /criterios\s+de\s+aceptaci[oó]n/i) ?? '').trim()}\n`);

  const rl = readline.createInterface({ input: process.stdin, output: process.stdout });
  const answer = (await rl.question("¿Leíste el intent.md completo y lo apruebas? Escribe 'apruebo' para confirmar: ")).trim().toLowerCase();
  rl.close();
  if (answer !== 'apruebo') {
    console.log('[odd:approve] No aprobado. Pide al orquestador los ajustes que necesites.');
    process.exit(1);
  }

  updateActiveSpec({ intent_approval: approval });
  console.log(`[odd:approve] Aprobado por ${approval.approved_by}. Huella ${approval.sha256.slice(0, 12)}…`);
  console.log('[odd:approve] Dile al orquestador que continúe: bun run phase:advance --from=1 --to=2');
}

if (import.meta.main) {
  main();
}
