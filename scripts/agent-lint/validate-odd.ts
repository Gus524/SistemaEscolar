import fs from 'node:fs';
import path from 'node:path';
import type { LintError } from './validate-formats';

/** Fases que ya no existen en ODD (0–4). */
const INVALID_PHASE = /\b(Fase|Phase|State)\s+([5-9])\b/;
/** Términos del proyecto anterior que no deben aparecer en la gobernanza de este repositorio. */
const LEGACY_TERM = /\b(fideicomisos?|genexus|nx|mapperly|nsubstitute|hospitalcentral)\b|nx\.json|fideicomisos-web/i;

export const GOVERNANCE_DIRS = ['.agents', 'backend/.agents', 'frontend/.agents', '.claude', '.gemini'];
export const GOVERNANCE_FILES = ['AGENTS.md', 'CLAUDE.md', 'GEMINI.md', '.github/copilot-instructions.md'];

export function validateOddContent(filePath: string, content: string): LintError[] {
  const errors: LintError[] = [];
  content.split('\n').forEach((line, index) => {
    const phase = line.match(INVALID_PHASE);
    if (phase) {
      errors.push({
        file: `${filePath}:${index + 1}`,
        rule: 'odd-invalid-phase',
        message: `Referencia a '${phase[0]}': el flujo ODD solo tiene las fases 0 a 4.`,
      });
    }
    const legacy = line.match(LEGACY_TERM);
    if (legacy) {
      errors.push({
        file: `${filePath}:${index + 1}`,
        rule: 'odd-legacy-reference',
        message: `Referencia al proyecto anterior ('${legacy[0]}'). Adáptala al SistemaEscolar.`,
      });
    }
  });
  return errors;
}

/** Recorre los archivos markdown y JSON de gobernanza. */
export function listGovernanceFiles(rootDir: string): string[] {
  const files: string[] = [];
  const walk = (dir: string) => {
    if (!fs.existsSync(dir)) return;
    for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
      const full = path.join(dir, entry.name);
      if (entry.isDirectory()) walk(full);
      else if (/\.(md|json)$/.test(entry.name) && !entry.name.endsWith('.local.json')) files.push(full);
    }
  };
  GOVERNANCE_DIRS.forEach((d) => walk(path.join(rootDir, d)));
  GOVERNANCE_FILES.map((f) => path.join(rootDir, f)).filter((f) => fs.existsSync(f)).forEach((f) => files.push(f));
  return files;
}

export function runOddValidator(rootDir: string = process.cwd()): LintError[] {
  return listGovernanceFiles(rootDir).flatMap((file) =>
    validateOddContent(path.relative(rootDir, file), fs.readFileSync(file, 'utf8')),
  );
}
