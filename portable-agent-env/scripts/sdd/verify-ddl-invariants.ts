import { execSync } from 'node:child_process';

export interface VerificationResult {
  ok: boolean;
  reason?: string;
}

/**
 * Pure function to inspect staged files and staged diff for GeneXus Table DDL violations.
 * Allows SQL VIEW creation/alteration only in designated tenant view directories.
 */
export function checkDdlInvariants(stagedFiles: string[], diffText: string): VerificationResult {
  // 1. Check for EF Core migration files targeting backend tables
  for (const file of stagedFiles) {
    if (/backend\/.*\/Migrations\/.*\.cs$/i.test(file)) {
      return {
        ok: false,
        reason: `CRITICAL INVARIANT VIOLATION: EF Core migration file staged in legacy GeneXus backend domain ('${file}'). All GeneXus tables are strictly READ-ONLY.`,
      };
    }
  }

  // 2. Check for forbidden TABLE DDL statements in unified multiline diff additions
  const addedLines = diffText
    .split('\n')
    .filter((line) => line.startsWith('+') && !line.startsWith('+++'))
    .map((line) => line.slice(1));

  // Join all added lines into a single normalized buffer, stripping SQL comments and multiline breaks
  const rawBuffer = addedLines.join('\n');
  const normalizedBuffer = rawBuffer
    .replace(/\/\*[\s\S]*?\*\//g, ' ')
    .replace(/--.*$/gm, ' ')
    .replace(/\s+/g, ' ');

  const tableMatch = normalizedBuffer.match(/\b(CREATE|ALTER|DROP|TRUNCATE)\s+TABLE\b/i);
  if (tableMatch) {
    return {
      ok: false,
      reason: `CRITICAL INVARIANT VIOLATION: Attempted DDL operation '${tableMatch[0].toUpperCase()}' against GeneXus legacy database table. GeneXus tables are strictly READ-ONLY.`,
    };
  }

  // 3. Check for VIEW DDL statements and ensure they reside in authorized Tenant View paths
  const viewFiles = stagedFiles.filter((file) => {
    return /\.sql$/i.test(file);
  });

  for (const file of viewFiles) {
    // Check if the SQL file is located in an authorized tenant views directory (e.g., backend/<TENANT>/Views/ or backend/Views/)
    const isAllowedViewPath = /^backend\/([^\/]+\/)?Views\/.*\.sql$/i.test(file);
    if (!isAllowedViewPath) {
      return {
        ok: false,
        reason: `CRITICAL INVARIANT VIOLATION: SQL View script '${file}' must be located inside an authorized tenant Views directory ('backend/[TENANT]/Views/').`,
      };
    }
  }

  return { ok: true };
}

function main() {
  try {
    // Get staged files from git
    const stagedFilesOutput = execSync('git diff --cached --name-only', { encoding: 'utf8' });
    const stagedFiles = stagedFilesOutput
      .split('\n')
      .map((f) => f.trim())
      .filter((f) => f.length > 0);

    if (stagedFiles.length === 0) {
      console.log('OK: No staged files to verify for DDL invariants.');
      process.exit(0);
    }

    // Get staged diff from git
    const diffText = execSync('git diff --cached', { encoding: 'utf8' });

    const result = checkDdlInvariants(stagedFiles, diffText);
    if (!result.ok) {
      console.error(`ERROR: ${result.reason}`);
      process.exit(1);
    }

    console.log('OK: GeneXus DDL invariants verified successfully.');
    process.exit(0);
  } catch (error: any) {
    console.error(`ERROR: Verification script failed execution: ${error?.message || error}`);
    process.exit(1);
  }
}

// Execute main if run directly
if (import.meta.url === `file://${process.argv[1]}` || process.argv[1]?.endsWith('verify-ddl-invariants.ts')) {
  main();
}
