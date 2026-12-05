import fs from 'node:fs';
import path from 'node:path';
import { LintError } from './validate-formats';

export function getRegisteredPackageScripts(rootDir: string = process.cwd()): Set<string> {
  const pkgPath = path.join(rootDir, 'package.json');
  if (!fs.existsSync(pkgPath)) return new Set();

  try {
    const pkg = JSON.parse(fs.readFileSync(pkgPath, 'utf8'));
    return new Set(Object.keys(pkg.scripts || {}));
  } catch {
    return new Set();
  }
}

export function validateAgentScriptUsage(
  filePath: string,
  content: string,
  registeredScripts: Set<string>
): LintError[] {
  const errors: LintError[] = [];

  // Check 1: Prohibited raw un-scoped test execution instructions
  const unScopedTestRegex = /\b(dotnet\s+test|npm\s+test|pytest)\b(?!\s*--bc)/gi;
  const match = unScopedTestRegex.exec(content);
  if (match) {
    errors.push({
      file: filePath,
      rule: 'sdd-unscoped-test-command',
      message: `Agent prompt instructs raw un-scoped test execution '${match[1]}'. Must instruct exclusively: bun run test:scoped --bc=<bc_name>.`
    });
  }

  // Check 2: Verify `bun run <script>` invocations in agent prompts
  const bunRunRegex = /bun\s+run\s+([a-z0-9:-]+)/gi;
  let bunMatch: RegExpExecArray | null;
  while ((bunMatch = bunRunRegex.exec(content)) !== null) {
    const scriptName = bunMatch[1];
    // Exclude local file scripts (e.g. bun run scripts/...)
    if (scriptName.startsWith('scripts/')) continue;

    if (!registeredScripts.has(scriptName)) {
      errors.push({
        file: filePath,
        rule: 'sdd-unregistered-script',
        message: `Agent prompt references unregistered CLI script 'bun run ${scriptName}'. Script '${scriptName}' is not defined in package.json.`
      });
    }
  }

  return errors;
}

export function runScriptUsageValidator(rootDir: string = process.cwd()): LintError[] {
  const errors: LintError[] = [];
  const registeredScripts = getRegisteredPackageScripts(rootDir);

  function scanDir(dirPath: string) {
    if (!fs.existsSync(dirPath)) return;

    const entries = fs.readdirSync(dirPath, { withFileTypes: true });
    for (const entry of entries) {
      const fullPath = path.join(dirPath, entry.name);
      if (entry.isDirectory()) {
        scanDir(fullPath);
      } else if (entry.isFile() && entry.name.endsWith('.md')) {
        const relPath = path.relative(rootDir, fullPath);
        const content = fs.readFileSync(fullPath, 'utf8');

        if (fullPath.includes('/agents/')) {
          errors.push(...validateAgentScriptUsage(relPath, content, registeredScripts));
        }
      }
    }
  }

  scanDir(path.join(rootDir, '.agents'));
  scanDir(path.join(rootDir, 'backend', '.agents'));
  scanDir(path.join(rootDir, 'frontend', '.agents'));

  return errors;
}
