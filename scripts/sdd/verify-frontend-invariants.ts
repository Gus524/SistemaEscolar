import { execSync } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';

export interface VerificationResult {
  ok: boolean;
  reason?: string;
}

/**
 * Verifies Frontend invariants for staged files:
 * 1. Checks physical presence of `index.ts` barrel exports in modified frontend directories under `libs/`.
 * 2. Runs ESLint to enforce architecture boundaries, Jasmine prohibition, and Dumb component constraints.
 */
export function checkFrontendInvariants(stagedFiles: string[]): VerificationResult {
  const frontendFiles = stagedFiles.filter((f) => f.startsWith('frontend/'));

  if (frontendFiles.length === 0) {
    return { ok: true };
  }

  // 1. Audit missing barrel export index.ts files in modified directories under frontend/fideicomisos-web/libs/
  for (const file of frontendFiles) {
    if (file.includes('/libs/') && (file.endsWith('.ts') || file.endsWith('.html') || file.endsWith('.scss'))) {
      const dirPath = path.dirname(file);
      const indexPath = path.join(dirPath, 'index.ts');
      
      // If the directory doesn't have an index.ts barrel export
      if (!fs.existsSync(indexPath)) {
        return {
          ok: false,
          reason: `CRITICAL BARREL EXPORT VIOLATION: Directory '${dirPath}' is missing mandatory 'index.ts' barrel export file.`,
        };
      }
    }
  }

  // 2. Execute ESLint on frontend workspace
  try {
    const webDir = path.resolve(process.cwd(), 'frontend/fideicomisos-web');
    execSync('bunx nx lint', { cwd: webDir, encoding: 'utf8', stdio: 'pipe' });
  } catch (error: any) {
    const stdout = error.stdout?.toString() || '';
    const stderr = error.stderr?.toString() || '';
    const output = (stdout + '\n' + stderr).trim();
    const shortSummary = output.split('\n').slice(-10).join('\n');
    return {
      ok: false,
      reason: `CRITICAL LINTER & ARCHITECTURE VIOLATION:\n${shortSummary || error.message}`,
    };
  }

  return { ok: true };
}

function main() {
  try {
    const stagedFilesOutput = execSync('git diff --cached --name-only', { encoding: 'utf8' });
    const stagedFiles = stagedFilesOutput
      .split('\n')
      .map((f) => f.trim())
      .filter((f) => f.length > 0);

    const result = checkFrontendInvariants(stagedFiles);
    if (!result.ok) {
      console.error(`ERROR: ${result.reason}`);
      process.exit(1);
    }

    console.log('OK: Frontend invariants verified successfully.');
    process.exit(0);
  } catch (error: any) {
    console.error(`ERROR: Verification script failed: ${error?.message || error}`);
    process.exit(1);
  }
}

if (import.meta.url === `file://${process.argv[1]}` || process.argv[1]?.endsWith('verify-frontend-invariants.ts')) {
  main();
}
