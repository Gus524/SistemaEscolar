import { execSync } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';
import { readActiveSpec, getActiveSpecPath, assertPhase } from './spec-init';

function parseArgs() {
  const args = process.argv.slice(2);
  const parsed: Record<string, string> = {};
  for (let i = 0; i < args.length; i++) {
    if (args[i].startsWith('--')) {
      const parts = args[i].substring(2).split('=');
      parsed[parts[0]] = parts.length > 1 ? parts.slice(1).join('=') : args[++i];
    } else if (!parsed['spec']) {
      parsed['spec'] = args[i];
    }
  }
  return parsed;
}

function main() {
  // Enforce assertPhase(8) to require developer confirmation of QA and ADR phases
  const active = assertPhase(8, 'spec-archive');
  const args = parseArgs();
  let specPathArg = args['spec'] || active.spec_dir;

  const specDir = path.isAbsolute(specPathArg)
    ? specPathArg
    : path.resolve(process.cwd(), specPathArg);

  if (!fs.existsSync(specDir) || !fs.statSync(specDir).isDirectory()) {
    console.error(`ERROR: Target spec directory does not exist or is not a directory: ${specDir}`);
    process.exit(1);
  }

  const archiveBaseDir = path.resolve(process.cwd(), 'specs', 'archive');
  if (!fs.existsSync(archiveBaseDir)) {
    fs.mkdirSync(archiveBaseDir, { recursive: true });
  }

  const today = new Date().toISOString().split('T')[0];
  const specFolderName = path.basename(specDir);
  const destinationName = `${today}-${specFolderName}`;
  const destinationDir = path.join(archiveBaseDir, destinationName);

  try {
    fs.cpSync(specDir, destinationDir, { recursive: true });
    fs.rmSync(specDir, { recursive: true, force: true });
    
    // Remove active spec signature if present
    const activePath = getActiveSpecPath();
    if (fs.existsSync(activePath)) {
      fs.rmSync(activePath, { force: true });
    }

    console.log(`[spec-archive] SUCCESS: Spec successfully archived to ${destinationDir} and staged in git.`);
    process.exit(0);
  } catch (err: any) {
    console.error(`[spec-archive] ERROR: Failed to move spec to archive: ${err.message}`);
    process.exit(1);
  }
}

main();
