import { describe, expect, test } from 'bun:test';
import fs from 'node:fs';
import path from 'node:path';
import { evaluatePreCommit, evaluatePrePush } from '../hooks/git-guard';
import { buildInitialState, type ActiveSpecState } from '../spec-init';
import { makeStateRoot, removeDir } from './helpers';

const B = 'backend/SistemaEscolarBack';
const DOMAIN = `${B}/Domain/Entities/GrupoHorario.cs`;
const TEST = `${B}/SistemaEscolar.UnitTests/Domain/Reinscripcion/GrupoHorarioTests.cs`;

function spec(phase: number, red = false): ActiveSpecState {
  return {
    ...buildInitialState('cupo', 'backend', 'Reinscripcion', null),
    current_phase: phase,
    tdd: red ? { red_at: '2026-12-07T00:00:00Z', oracles: { [TEST]: 'abc' } } : undefined,
  };
}

describe('git-guard: pre-commit agnóstico al agente', () => {
  test('bloquea código de la app sin tarea activa o antes de la Fase 2', () => {
    expect(evaluatePreCommit([DOMAIN], null).allow).toBeFalse();
    expect(evaluatePreCommit([DOMAIN], spec(1)).reason).toContain('aprobación humana 1');
    expect(evaluatePreCommit(['specs/cupo/intent.md', 'docs/odd/README.md'], spec(1)).allow).toBeTrue();
  });

  test('en Fase 2 exige RED antes de commitear código de producción', () => {
    expect(evaluatePreCommit([TEST], spec(2, false)).allow).toBeTrue();
    expect(evaluatePreCommit([DOMAIN], spec(2, false)).reason).toContain('tdd:red');
    expect(evaluatePreCommit([DOMAIN], spec(2, true), { alteredOracles: [] }).allow).toBeTrue();
  });

  test('en Fase 2 GREEN bloquea si algún oráculo RED fue alterado', () => {
    const verdict = evaluatePreCommit([DOMAIN], spec(2, true), { alteredOracles: [TEST] });
    expect(verdict.allow).toBeFalse();
    expect(verdict.reason).toContain('oráculos');
  });

  test('en Fases 3 y 4 el código de la app queda congelado', () => {
    expect(evaluatePreCommit([DOMAIN], spec(3, true)).reason).toContain('Fase 3');
    expect(evaluatePreCommit(['specs/cupo/reports/qa-report.md'], spec(3, true)).allow).toBeTrue();
  });

  test('protege archivos de gobernanza salvo mantenimiento humano explícito', () => {
    for (const file of ['.githooks/pre-commit', '.gemini/settings.json', '.claude/settings.json', 'scripts/sdd/tdd.ts']) {
      expect(evaluatePreCommit([file], null).allow).toBeFalse();
      expect(evaluatePreCommit([file], null, { maintenance: true }).allow).toBeTrue();
    }
  });
});

describe('git-guard: pre-push universal', () => {
  test('bloquea push directo a main, master o develop', () => {
    expect(evaluatePrePush('refs/heads/main aaa refs/heads/main bbb\n').allow).toBeFalse();
    expect(evaluatePrePush('refs/heads/develop aaa refs/heads/develop bbb\n').allow).toBeFalse();
    expect(evaluatePrePush('refs/heads/feat/x aaa refs/heads/master bbb\n').allow).toBeFalse();
  });

  test('permite push a ramas de trabajo', () => {
    expect(evaluatePrePush('refs/heads/chore/SEP-78 aaa refs/heads/chore/SEP-78 bbb\n').allow).toBeTrue();
    expect(evaluatePrePush('refs/heads/feat/cupo-nulo aaa refs/heads/feat/cupo-nulo bbb\n').allow).toBeTrue();
  });
});

describe('git-guard CLI y configuración Gemini', () => {
  test('pre-commit CLI bloquea git mv de un archivo de gobernanza protegido', () => {
    const tmpRepo = makeStateRoot();
    const state = makeStateRoot();
    const runGit = (args: string[]) => Bun.spawnSync(['git', ...args], { cwd: tmpRepo });
    runGit(['init']);
    runGit(['config', 'user.email', 'test@example.com']);
    runGit(['config', 'user.name', 'Test']);
    fs.mkdirSync(path.join(tmpRepo, '.githooks'), { recursive: true });
    fs.writeFileSync(path.join(tmpRepo, '.githooks', 'pre-commit'), '#!/bin/sh\n');
    runGit(['add', '.githooks/pre-commit']);
    runGit(['commit', '-m', 'init']);
    runGit(['mv', '.githooks/pre-commit', 'escaped-hook.sh']);

    const guardScript = path.resolve('scripts/sdd/hooks/git-guard.ts');
    const proc = Bun.spawnSync(['bun', 'run', guardScript, 'pre-commit'], {
      cwd: tmpRepo,
      env: { ...process.env, ODD_STATE_ROOT: state, ODD_GOVERNANCE_MAINTENANCE: '' },
    });
    removeDir(tmpRepo);
    removeDir(state);
    expect(proc.exitCode).toBe(1);
    expect(proc.stderr.toString()).toContain('.githooks/pre-commit');
  });

  test('.gemini/settings.json define timeouts en milisegundos (>= 1000)', () => {
    const cfg = JSON.parse(fs.readFileSync('.gemini/settings.json', 'utf8'));
    const allHooks = [...cfg.hooks.BeforeTool, ...cfg.hooks.AfterTool].flatMap((g: any) => g.hooks);
    expect(allHooks.length).toBeGreaterThan(0);
    for (const h of allHooks) {
      expect(h.timeout).toBeGreaterThanOrEqual(1000);
    }
  });
});
