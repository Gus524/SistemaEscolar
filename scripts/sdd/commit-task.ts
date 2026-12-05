import { execSync } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';
import { assertPhase, readActiveSpec } from './spec-init';


function printClaimCheck(status: string, summary: string, commitHash: string | null = null, artifactPath: string | null = null) {
  console.log('===CLAIM_CHECK_START===');
  console.log(`status: "${status}"`);
  console.log(`summary: "${summary}"`);
  console.log(`commit_hash: "${commitHash || 'null'}"`);
  console.log(`artifact_path: "${artifactPath || 'null'}"`);
  console.log('===CLAIM_CHECK_END===');
}

function parseArgs() {
  const args = process.argv.slice(2);
  const parsed: Record<string, string> = {};

  for (let i = 0; i < args.length; i++) {
    const arg = args[i];
    if (arg.startsWith('--')) {
      const parts = arg.substring(2).split('=');
      const key = parts[0];
      const val = parts.length > 1 ? parts.slice(1).join('=') : args[++i];
      parsed[key] = val;
    }
  }

  return parsed;
}

function main() {
  const args = parseArgs();
  const taskId = args['task'];
  let manifestPath = args['manifest'];
  const commitMsg = args['msg'];
  const scopeType = (args['scope'] || 'backend').toLowerCase();

  if (!taskId || !commitMsg) {
    console.error('Usage: bun run scripts/commit-task.ts --task=<TASK-ID> [--manifest=<PATH>] --msg="<MESSAGE>" [--scope=backend|frontend]');
    printClaimCheck('FAILURE_INVALID_ARGS', 'Parametros insuficientes para commit-task');
    process.exit(1);
  }

  const activeSpec = assertPhase(5, 'commit-task');


  if (!manifestPath) {
    if (activeSpec) {
      const manifestsDir = path.resolve(process.cwd(), activeSpec.spec_dir, 'manifests');
      manifestPath = path.join(manifestsDir, `manifest-${taskId.toLowerCase()}.txt`);
      if (!fs.existsSync(manifestPath)) {
        manifestPath = path.join(activeSpec.artifacts_dir, `chunk-${taskId}-files.txt`);
      }
    } else {
      console.error('ERROR: Missing --manifest argument and no active spec found in .sdd/active_spec.json.');
      printClaimCheck('FAILURE_INVALID_ARGS', 'No se especifico manifest ni hay active_spec.json');
      process.exit(1);
    }
  }

  const cleanManifestPath = manifestPath.startsWith('/') && !fs.existsSync(manifestPath)
    ? manifestPath.replace(/^\/+/, '')
    : manifestPath;

  const absManifestPath = path.isAbsolute(cleanManifestPath)
    ? cleanManifestPath
    : path.resolve(process.cwd(), cleanManifestPath);

  if (!fs.existsSync(absManifestPath)) {
    console.error(`ERROR: Manifest file does not exist: ${absManifestPath}`);
    printClaimCheck('FAILURE_MANIFEST_NOT_FOUND', `No se encontro el archivo manifiesto ${manifestPath}`);
    process.exit(1);
  }

  const rawManifestContent = fs.readFileSync(absManifestPath, 'utf8');
  if (!rawManifestContent.includes('GENERATED_BY_MANIFEST_CREATE_CLI')) {
    console.error(`[GOVERNANCE ERROR] Manifest file '${absManifestPath}' was created manually instead of calling 'bun run manifest:create'.`);
    printClaimCheck('FAILURE_MANUAL_MANIFEST', `El manifiesto fue creado manualmente. Debe ejecutarse 'bun run manifest:create --chunk=${taskId} --files="..."'.`);
    process.exit(1);
  }

  const fileLines = rawManifestContent
    .split('\n')
    .map((l) => l.trim())
    .filter((l) => l.length > 0 && !l.startsWith('#'));

  if (fileLines.length === 0) {
    console.error(`ERROR: Manifest file is empty: ${absManifestPath}`);
    printClaimCheck('FAILURE_MANIFEST_EMPTY', `El manifiesto ${manifestPath} no contiene archivos.`);
    process.exit(1);
  }

  console.log(`[commit-task] Staging ${fileLines.length} files for ${taskId}...`);
  for (const file of fileLines) {
    try {
      execSync(`git add "${file}"`, { stdio: 'inherit' });
    } catch (err) {
      console.error(`[commit-task] Error adding file: ${file}`);
      printClaimCheck('FAILURE_STAGING_ERROR', `Error al agregar archivo ${file} a git stage.`);
      process.exit(1);
    }
  }

  // Phase A: Scope Invariant Verifications
  console.log(`[commit-task] Verificando invariantes de arquitectura (${scopeType})...`);
  try {
    if (scopeType === 'frontend') {
      execSync('bun run verify:frontend-invariants', { stdio: 'inherit' });
    } else {
      execSync('bun run verify:ddl', { stdio: 'inherit' });
    }
  } catch (invErr) {
    console.error(`[commit-task] Violacion de invariantes detectada (${scopeType}). Ejecutando aislamiento en stash...`);
    try {
      execSync(`bun run task:stash isolate ${taskId}`, { stdio: 'inherit' });
    } catch (stashErr) {
      execSync('git reset', { stdio: 'ignore' });
    }
    printClaimCheck('FAILURE_INVARIANT_VIOLATION', `Violacion de invariantes para ${taskId} en scope ${scopeType}`);
    process.exit(1);
  }

  // Phase B: Compilation & Build Verification
  console.log(`[commit-task] Verificando compilacion/build (${scopeType})...`);
  try {
    if (scopeType === 'frontend') {
      const webDir = path.resolve(process.cwd(), 'frontend/fideicomisos-web');
      if (fs.existsSync(webDir)) {
        execSync('bun run build', { cwd: webDir, stdio: 'pipe', encoding: 'utf-8' });
      } else {
        console.warn(`[commit-task] Warning: Frontend directory '${webDir}' not found, skipping frontend build step.`);
      }
    } else {
      execSync('dotnet build backend/FideicomisosBack.sln', { stdio: 'pipe', encoding: 'utf-8' });
    }
  } catch (buildErr: any) {
    console.error(`[commit-task] Error de compilacion/build detectado. Ejecutando aislamiento automatico con task-stash.ts...`);
    
    // Save build error output to a log file
    const manifestDir = path.dirname(absManifestPath);
    const errorLogPath = path.join(manifestDir, `task-${taskId}-error.log`);
    const errorOutput = buildErr.stdout || buildErr.stderr || buildErr.message || "Unknown build error";
    fs.writeFileSync(errorLogPath, errorOutput, 'utf8');

    try {
      execSync(`bun run task:stash isolate ${taskId}`, { stdio: 'inherit' });
      console.log(`[commit-task] Cambios aislados exitosamente en stash para ${taskId}.`);
    } catch (stashErr) {
      console.error(`[commit-task] Fallo el aislamiento automatico en stash. Deshaciendo staging...`);
      execSync('git reset', { stdio: 'ignore' });
    }
    printClaimCheck('FAILURE_COMPILATION_ERROR', `Compilacion fallida para ${taskId}. Cambios aislados con task-stash.ts. El log de error esta disponible en: ${errorLogPath}`, null, errorLogPath);
    process.exit(1);
  }

  // Phase C: Commit Execution
  console.log(`[commit-task] Realizando commit...`);
  try {
    execSync(`git commit -m "${commitMsg.replace(/"/g, '\\"')}"`, { stdio: 'inherit' });
    const commitHash = execSync('git rev-parse --short HEAD', { encoding: 'utf8' }).trim();
    console.log(`[commit-task] Commit exitoso: ${commitHash}`);
    printClaimCheck('SUCCESS', `Commit realizado exitosamente para ${taskId}`, commitHash);
    process.exit(0);
  } catch (commitErr) {
    console.error(`[commit-task] Error al ejecutar git commit.`);
    try {
      execSync(`bun run task:stash isolate ${taskId}`, { stdio: 'inherit' });
    } catch (stashErr) {
      execSync('git reset', { stdio: 'ignore' });
    }
    printClaimCheck('FAILURE_COMMIT_EXECUTION_ERROR', `Error ejecutando git commit para ${taskId}`);
    process.exit(1);
  }
}

main();
