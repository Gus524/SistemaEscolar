import { flag, git, parseArgs, PATHS, run } from './lib/common';
import { assertPhase } from './spec-init';

export const USAGE = 'Uso: bun run commit:task --msg="<mensaje>" <archivo1> [archivo2 ...]';

function claimCheck(status: 'SUCCESS' | 'FAILURE', summary: string, commit: string | null = null) {
  console.log('===CLAIM_CHECK_START===');
  console.log(`status: "${status}"`);
  console.log(`summary: "${summary.replace(/"/g, "'")}"`);
  console.log(`commit_hash: "${commit ?? 'N/A'}"`);
  console.log('===CLAIM_CHECK_END===');
}

function unstage(files: string[]) {
  git(['restore', '--staged', '--', ...files]);
}

function main() {
  const args = parseArgs(process.argv.slice(2));
  const message = flag(args, 'msg');
  const files = args.positional;
  if (!message || files.length === 0) {
    console.error(USAGE);
    process.exit(1);
  }

  assertPhase([2, 4], 'commit:task');

  const add = git(['add', '--', ...files]);
  if (add.status !== 0) {
    console.error(add.stderr);
    claimCheck('FAILURE', 'No se pudieron agregar los archivos al stage');
    process.exit(1);
  }

  if (files.some((f) => f.startsWith('backend/'))) {
    console.log('[commit:task] Compilando el backend...');
    const build = run('dotnet', ['build', PATHS.backendSln, '-nologo', '-v', 'q']);
    if (build.status !== 0) {
      console.error(build.stdout.split('\n').filter((l) => /error/i.test(l)).slice(0, 20).join('\n'));
      unstage(files);
      claimCheck('FAILURE', 'La compilación del backend falló; se quitaron los archivos del stage');
      process.exit(1);
    }
  }

  if (files.some((f) => f.startsWith('frontend/'))) {
    console.log('[commit:task] Verificando invariantes del frontend...');
    const verify = run('bun', ['run', 'scripts/sdd/verify-frontend-invariants.ts', '--staged'], { inherit: true });
    if (verify.status !== 0) {
      unstage(files);
      claimCheck('FAILURE', 'Violación de invariantes del frontend; se quitaron los archivos del stage');
      process.exit(1);
    }
  }

  const commit = git(['commit', '-m', message]);
  if (commit.status !== 0) {
    console.error(commit.stdout + commit.stderr);
    unstage(files);
    claimCheck('FAILURE', 'git commit falló');
    process.exit(1);
  }
  const hash = git(['rev-parse', '--short', 'HEAD']).stdout.trim();
  claimCheck('SUCCESS', `Commit ${hash} con ${files.length} archivo(s)`, hash);
}

if (import.meta.main) {
  main();
}
