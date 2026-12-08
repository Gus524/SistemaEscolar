import { describe, expect, test } from 'bun:test';
import { evaluateCommand } from '../hooks/pre-tool-command-check';
import { makeStateRoot, removeDir } from './helpers';

const denied = (cmd: string, oraclesLocked = false) => evaluateCommand(cmd, { oraclesLocked }).decision === 'deny';

describe('hook de comandos: reglas', () => {
  test('pruebas no acotadas se bloquean; test:scoped y pruebas de gobernanza se permiten', () => {
    expect(denied('dotnet test backend/SistemaEscolarBack/SistemaEscolarBack.sln')).toBeTrue();
    expect(denied('cd frontend/SistemaEscolarFront && bunx ng test')).toBeTrue();
    expect(denied('npm run test')).toBeTrue();
    expect(denied('bun test')).toBeTrue();
    expect(denied('bun run test:scoped --bc=Reinscripcion')).toBeFalse();
    expect(denied('bun test scripts/sdd scripts/agent-lint')).toBeFalse();
  });

  test('push forzado, push a main/develop, merge y comandos destructivos se bloquean', () => {
    expect(denied('git push --force origin feature/x')).toBeTrue();
    expect(denied('git push -f')).toBeTrue();
    expect(denied('git push origin develop')).toBeTrue();
    expect(denied('git push origin HEAD:main')).toBeTrue();
    expect(denied('git merge feature/x')).toBeTrue();
    expect(denied('gh pr merge 12 --squash')).toBeTrue();
    expect(denied('git reset --hard HEAD~1')).toBeTrue();
    expect(denied('git commit --no-verify -m x')).toBeTrue();
    expect(denied('git commit -n -m x')).toBeTrue();
    expect(denied('git commit -anm x')).toBeTrue();
    expect(denied('git push --no-verify origin feat/x')).toBeTrue();
    expect(denied('git -c core.hooksPath=/dev/null commit -m x')).toBeTrue();
    expect(denied('ODD_GOVERNANCE_MAINTENANCE=1 git commit -m x')).toBeTrue();
    expect(denied('ODD_SKIP_GIT_GUARD=1 git commit -m x')).toBeTrue();
    expect(denied('rm -rf backend')).toBeTrue();
    expect(denied('git push -u origin feat/cupo-nulo')).toBeFalse();
    expect(denied('git commit -m "fix(reinscripcion): cupo"')).toBeFalse();
  });

  test('odd:approve devuelve ask cuando es comando único y deny si se encadena o envuelve', () => {
    expect(evaluateCommand('bun run odd:approve').decision).toBe('ask');
    expect(evaluateCommand('bun scripts/sdd/approve.ts').decision).toBe('ask');
    expect(evaluateCommand('bun run ./scripts/sdd/approve.ts').decision).toBe('ask');
    expect(denied('bun run odd:approve && bun run phase:advance --from=1 --to=2')).toBeTrue();
    expect(denied('echo ok; bun scripts/sdd/approve.ts')).toBeTrue();
    expect(denied('bash -c "bun run odd:approve"')).toBeTrue();
    expect(denied('(bun run odd:approve)')).toBeTrue();
    expect(denied('bun run odd:approve &')).toBeTrue();
  });

  test('no se escribe sobre estado ni gobernanza; leer sí se permite', () => {
    expect(denied('echo {} > .sdd/active_spec.json')).toBeTrue();
    expect(denied("sed -i 's/exit(2)/exit(0)/' scripts/sdd/hooks/pre-tool-command-check.ts")).toBeTrue();
    expect(denied('rm .claude/settings.json')).toBeTrue();
    expect(denied('rm .gemini/settings.json')).toBeTrue();
    expect(denied('rm .githooks/pre-commit')).toBeTrue();
    expect(denied('echo x > GEMINI.md')).toBeTrue();
    expect(denied('echo x > .github/copilot-instructions.md')).toBeTrue();
    expect(denied('echo x > .github/workflows/odd-ci.yml')).toBeTrue();
    expect(denied('git config core.hooksPath /dev/null')).toBeTrue();
    expect(denied('git config --unset core.hooksPath')).toBeTrue();
    expect(denied('cat .sdd/active_spec.json')).toBeFalse();
    expect(denied('bun run scripts/sdd/spec-status.ts 2>&1 | tail -5')).toBeFalse();
  });

  test('en GREEN las pruebas RED no se modifican desde la terminal', () => {
    const cmd = "sed -i 's/Throw/NotThrow/' backend/SistemaEscolarBack/SistemaEscolar.UnitTests/Domain/X.cs";
    expect(denied(cmd, false)).toBeFalse();
    expect(denied(cmd, true)).toBeTrue();
    expect(denied('cat backend/SistemaEscolarBack/SistemaEscolar.UnitTests/Domain/X.cs', true)).toBeFalse();
  });
});

describe('hook de comandos: formatos de entrada', () => {
  const runHook = (payload: unknown) => {
    const root = makeStateRoot();
    const proc = Bun.spawnSync(['bun', 'run', 'scripts/sdd/hooks/pre-tool-command-check.ts'], {
      env: { ...process.env, ODD_STATE_ROOT: root },
      stdin: new TextEncoder().encode(JSON.stringify(payload)),
    });
    removeDir(root);
    return proc;
  };

  test('Claude Code: bloquea con exit 2 y motivo en stderr; odd:approve emite hookSpecificOutput ask', () => {
    const r = runHook({ tool_name: 'Bash', tool_input: { command: 'git merge develop' } });
    expect(r.exitCode).toBe(2);
    expect(r.stderr.toString()).toContain('Fusión prohibida');
    expect(runHook({ tool_name: 'Bash', tool_input: { command: 'git status' } }).exitCode).toBe(0);
    const askRes = runHook({ tool_name: 'Bash', tool_input: { command: 'bun run odd:approve' } });
    expect(askRes.exitCode).toBe(0);
    expect(JSON.parse(askRes.stdout.toString()).hookSpecificOutput.permissionDecision).toBe('ask');
  });

  test('Gemini CLI: bloquea con exit 2 y motivo en stderr; odd:approve emite JSON decision ask', () => {
    const r = runHook({ tool_name: 'run_shell_command', tool_input: { command: 'git merge develop' } });
    expect(r.exitCode).toBe(2);
    expect(r.stderr.toString()).toContain('Fusión prohibida');
    expect(runHook({ tool_name: 'run_shell_command', tool_input: { command: 'git status' } }).exitCode).toBe(0);
    const askRes = runHook({ hook_event_name: 'BeforeTool', tool_name: 'run_shell_command', tool_input: { command: 'bun run odd:approve' } });
    expect(askRes.exitCode).toBe(0);
    expect(JSON.parse(askRes.stdout.toString()).decision).toBe('ask');
    const argsRes = runHook({ hook_event_name: 'BeforeTool', tool_name: 'run_shell_command', args: { command: 'bun run odd:approve' } });
    expect(argsRes.exitCode).toBe(0);
    expect(JSON.parse(argsRes.stdout.toString()).decision).toBe('ask');
  });

  test('formato agnóstico: responde JSON con la decisión allow/ask/deny', () => {
    const r = runHook({ toolCall: { name: 'run_command', args: { CommandLine: 'dotnet test' } } });
    expect(r.exitCode).toBe(0);
    expect(JSON.parse(r.stdout.toString()).decision).toBe('deny');
    const rLower = runHook({ toolCall: { name: 'run_command', args: { command: 'git merge main' } } });
    expect(rLower.exitCode).toBe(0);
    expect(JSON.parse(rLower.stdout.toString()).decision).toBe('deny');
    const rAsk = runHook({ toolCall: { name: 'run_command', args: { CommandLine: 'bun run odd:approve' } } });
    expect(rAsk.exitCode).toBe(0);
    expect(JSON.parse(rAsk.stdout.toString()).decision).toBe('ask');
  });
});
