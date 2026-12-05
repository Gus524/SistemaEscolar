import { afterEach, beforeEach, describe, expect, test } from 'bun:test';
import fs from 'node:fs';
import path from 'node:path';
import { sha256 } from '../lib/common';
import { makeStateRoot, removeDir, runScript, VALID_EXPLORER, VALID_INTENT } from './helpers';

function readState(root: string) {
  return JSON.parse(fs.readFileSync(path.join(root, '.sdd', 'active_spec.json'), 'utf8'));
}

function writeState(root: string, patch: Record<string, unknown>) {
  const file = path.join(root, '.sdd', 'active_spec.json');
  fs.writeFileSync(file, JSON.stringify({ ...readState(root), ...patch }, null, 2));
}

describe('ciclo de vida ODD: spec:init, spec:status y phase:advance', () => {
  let root: string;

  beforeEach(() => {
    root = makeStateRoot();
  });
  afterEach(() => removeDir(root));

  test('spec:init crea el estado en Fase 0 con commit base y carpeta de la spec', () => {
    const r = runScript('spec-init.ts', ['--slug=cupo-nulo', '--scope=backend', '--bc=Reinscripcion'], root);
    expect(r.exitCode).toBe(0);
    expect(r.stdout).toContain("OK: Spec 'cupo-nulo' iniciada");
    const state = readState(root);
    expect(state.current_phase).toBe(0);
    expect(state.bc).toBe('Reinscripcion');
    expect(state.base_commit).toMatch(/^[0-9a-f]{40}$/);
    expect(fs.existsSync(path.join(root, 'specs', 'cupo-nulo', 'reports'))).toBeTrue();
  });

  test('spec:init rechaza slugs inválidos y una segunda spec mientras otra está activa', () => {
    expect(runScript('spec-init.ts', ['--slug=Mal Slug'], root).exitCode).toBe(1);
    runScript('spec-init.ts', ['--slug=primera'], root);
    const second = runScript('spec-init.ts', ['--slug=segunda'], root);
    expect(second.exitCode).toBe(1);
    expect(second.stderr).toContain("ya hay una spec activa ('primera'");
  });

  test('spec:status informa NO_ACTIVE_SPEC o el estado actual', () => {
    expect(runScript('spec-status.ts', [], root).stdout).toContain('NO_ACTIVE_SPEC');
    runScript('spec-init.ts', ['--slug=cupo-nulo', '--bc=Reinscripcion'], root);
    const status = runScript('spec-status.ts', [], root).stdout;
    expect(status).toContain('[ACTIVE SPEC STATUS]');
    expect(status).toContain('Fase:         0');
  });

  test('0 -> 1 exige context.md', () => {
    runScript('spec-init.ts', ['--slug=cupo-nulo'], root);
    const blocked = runScript('phase-advance.ts', ['--from=0', '--to=1'], root);
    expect(blocked.exitCode).toBe(1);
    expect(blocked.stderr).toContain('Falta specs/cupo-nulo/context.md');

    fs.writeFileSync(path.join(root, 'specs', 'cupo-nulo', 'context.md'), '# Contexto\n');
    expect(runScript('phase-advance.ts', ['--from=0', '--to=1'], root).exitCode).toBe(0);
    expect(readState(root).current_phase).toBe(1);
  });

  test('no se puede saltar fases ni declarar una fase distinta a la actual', () => {
    runScript('spec-init.ts', ['--slug=cupo-nulo'], root);
    expect(runScript('phase-advance.ts', ['--from=0', '--to=2'], root).stderr).toContain('no se pueden saltar fases');
    expect(runScript('phase-advance.ts', ['--from=1', '--to=2'], root).stderr).toContain('no en la 1');
  });

  test('1 -> 2 exige artefactos válidos y aprobación humana ligada a la huella de intent.md', () => {
    runScript('spec-init.ts', ['--slug=cupo-nulo'], root);
    writeState(root, { current_phase: 1 });
    const dir = path.join(root, 'specs', 'cupo-nulo');
    fs.writeFileSync(path.join(dir, 'explorer-report.md'), VALID_EXPLORER);
    fs.writeFileSync(path.join(dir, 'intent.md'), VALID_INTENT);

    const noApproval = runScript('phase-advance.ts', ['--from=1', '--to=2'], root);
    expect(noApproval.exitCode).toBe(1);
    expect(noApproval.stderr).toContain('Falta la aprobación humana 1');

    writeState(root, { intent_approval: { sha256: sha256(VALID_INTENT), approved_at: new Date().toISOString() } });
    fs.appendFileSync(path.join(dir, 'intent.md'), '\n- [ ] Criterio agregado después de aprobar.\n');
    const changed = runScript('phase-advance.ts', ['--from=1', '--to=2'], root);
    expect(changed.exitCode).toBe(1);
    expect(changed.stderr).toContain('cambió después de aprobarse');

    fs.writeFileSync(path.join(dir, 'intent.md'), VALID_INTENT);
    expect(runScript('phase-advance.ts', ['--from=1', '--to=2'], root).exitCode).toBe(0);
  });

  test('2 -> 3 exige RED y GREEN registrados', () => {
    runScript('spec-init.ts', ['--slug=cupo-nulo'], root);
    writeState(root, { current_phase: 2 });
    const blocked = runScript('phase-advance.ts', ['--from=2', '--to=3'], root);
    expect(blocked.stderr).toContain('No hay fase RED registrada');
    expect(blocked.stderr).toContain('No hay fase GREEN registrada');
  });

  test('3 -> 4 exige verificaciones automáticas en verde y reporte QA PASSED', () => {
    runScript('spec-init.ts', ['--slug=cupo-nulo'], root);
    writeState(root, { current_phase: 3, qa: { automated: 'FAIL', checks: [], generated_at: '' } });
    const blocked = runScript('phase-advance.ts', ['--from=3', '--to=4'], root);
    expect(blocked.stderr).toContain('no están en verde');
  });

  test('un retroceso exige motivo y limpia los registros que pierden validez', () => {
    runScript('spec-init.ts', ['--slug=cupo-nulo'], root);
    writeState(root, {
      current_phase: 3,
      intent_approval: { sha256: 'x', approved_at: '' },
      tdd: { red_at: 'r', green_at: 'g', oracles: {} },
      qa: { automated: 'FAIL', checks: [], generated_at: '' },
    });
    expect(runScript('phase-advance.ts', ['--from=3', '--to=2'], root).stderr).toContain('requiere --reason');

    expect(runScript('phase-advance.ts', ['--from=3', '--to=2', '--reason=QA rechazó la implementación'], root).exitCode).toBe(0);
    const state = readState(root);
    expect(state.current_phase).toBe(2);
    expect(state.qa).toBeUndefined();
    expect(state.tdd.red_at).toBe('r');
    expect(state.tdd.green_at).toBeUndefined();
    expect(state.intent_approval).toBeDefined();
    expect(state.history.at(-1).reason).toBe('QA rechazó la implementación');
  });
});
