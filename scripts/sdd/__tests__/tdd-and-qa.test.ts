import { afterEach, beforeEach, describe, expect, test } from 'bun:test';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { sha256 } from '../lib/common';
import { buildApproval } from '../approve';
import { alteredOracles } from '../phase-advance';
import { computeChangedCoverage, parseCobertura } from '../qa-global-coverage';
import { renderReport } from '../qa-init-report';
import { buildInitialState } from '../spec-init';
import { classifyFailure, evaluateGreen, evaluateRed, type SuiteRun } from '../tdd';
import { validateArtifactContent } from '../verify-artifact';

const red = (passed: boolean, output = ''): SuiteRun => ({ scope: 'backend', passed, output });

describe('tdd:red / tdd:green', () => {
  test('RED exige pruebas nuevas y que fallen', () => {
    expect(evaluateRed([red(false)], []).message).toContain('No hay archivos de prueba');
    expect(evaluateRed([red(true)], ['T.cs']).message).toContain('Las pruebas pasan');
    expect(evaluateRed([red(false, 'Failed X [1 ms]')], ['T.cs'])).toMatchObject({ ok: true, failure: 'assertion' });
    expect(evaluateRed([red(false, 'X.cs(10,5): error CS1061: no contiene VerificarCupoDisponible')], ['T.cs']).failure).toBe('compile');
  });

  test('clasifica fallas de compilación de C# y TypeScript', () => {
    expect(classifyFailure('error TS2339: Property')).toBe('compile');
    expect(classifyFailure('Expected true to be false')).toBe('assertion');
  });

  test('GREEN exige RED previo, oráculos intactos y pruebas en verde', () => {
    expect(evaluateGreen(undefined, [], []).message).toContain('No hay fase RED');
    const record = { red_at: 'r', oracles: {} };
    expect(evaluateGreen(record, [], ['T.cs']).message).toContain('Se modificaron oráculos');
    expect(evaluateGreen(record, [red(false)], []).message).toContain('siguen en rojo');
    expect(evaluateGreen(record, [red(true)], []).ok).toBeTrue();
  });

  describe('huellas de oráculos', () => {
    let dir: string;
    beforeEach(() => (dir = fs.mkdtempSync(path.join(os.tmpdir(), 'odd-oraculos-'))));
    afterEach(() => fs.rmSync(dir, { recursive: true, force: true }));

    test('detecta pruebas modificadas o borradas', () => {
      const file = path.join(dir, 'T.cs');
      fs.writeFileSync(file, 'assert x');
      const oracles = { [file]: sha256('assert x') };
      expect(alteredOracles(oracles)).toEqual([]);
      fs.writeFileSync(file, 'assert y');
      expect(alteredOracles(oracles)).toEqual([file]);
      fs.rmSync(file);
      expect(alteredOracles(oracles)).toEqual([file]);
    });
  });
});

describe('aprobación humana 1', () => {
  test('solo en Fase 1 y con la huella de intent.md', () => {
    const spec = buildInitialState('cupo', 'backend', 'Reinscripcion', null);
    expect(() => buildApproval(spec, 'x')).toThrow('Fase 0');
    const approval = buildApproval({ ...spec, current_phase: 1 }, 'contenido');
    expect(approval.sha256).toBe(sha256('contenido'));
  });

  test('CLI aprueba intent válido sin TTY ni texto manual y guarda su huella SHA-256', () => {
    const root = fs.mkdtempSync(path.join(os.tmpdir(), 'odd-state-'));
    fs.mkdirSync(path.join(root, '.sdd'));
    fs.mkdirSync(path.join(root, 'specs', 'cupo'), { recursive: true });
    const intent = [
      '# Intent: cupo',
      '## 1. Objetivo y Alcance',
      'Evitar cupo nulo en GrupoHorario.',
      '## 2. Invariantes y Reglas de Negocio',
      '- Disponibles null o < 1 se rechaza.',
      '## 4. Skills Aplicables',
      '- `ddd-technical-patterns`',
      '## 5. Criterios de Aceptación',
      '- [ ] GrupoHorario rechaza cupo nulo.',
    ].join('\n');
    fs.writeFileSync(path.join(root, 'specs', 'cupo', 'intent.md'), intent);
    fs.writeFileSync(path.join(root, '.sdd', 'active_spec.json'), JSON.stringify({ ...buildInitialState('cupo', 'backend', undefined, null), current_phase: 1 }));
    const proc = Bun.spawnSync(['bun', 'run', 'scripts/sdd/approve.ts'], { env: { ...process.env, ODD_STATE_ROOT: root } });
    const updated = JSON.parse(fs.readFileSync(path.join(root, '.sdd', 'active_spec.json'), 'utf8'));
    fs.rmSync(root, { recursive: true, force: true });
    expect(proc.exitCode).toBe(0);
    expect(updated.intent_approval?.sha256).toBe(sha256(intent));
  });

  test('CLI rechaza aprobar si intent.md falta o no pasa verify:artifact', () => {
    const root = fs.mkdtempSync(path.join(os.tmpdir(), 'odd-state-'));
    fs.mkdirSync(path.join(root, '.sdd'));
    fs.writeFileSync(path.join(root, '.sdd', 'active_spec.json'), JSON.stringify({ ...buildInitialState('cupo', 'backend', undefined, null), current_phase: 1 }));
    const proc = Bun.spawnSync(['bun', 'run', 'scripts/sdd/approve.ts'], { env: { ...process.env, ODD_STATE_ROOT: root } });
    fs.rmSync(root, { recursive: true, force: true });
    expect(proc.exitCode).toBe(1);
    expect(proc.stderr.toString()).toContain('intent.md no es válido');
  });
});

describe('cobertura del código modificado', () => {
  const xml = `<coverage><sources><source>/repo/backend/SistemaEscolarBack/</source></sources><packages><package name="Domain"><classes>
    <class name="Domain.Entities.GrupoHorario" filename="Domain/Entities/GrupoHorario.cs"><methods><method name="V"><lines><line number="10" hits="1"/></lines></method></methods>
      <lines><line number="10" hits="1"/><line number="11" hits="1"/><line number="12" hits="0"/><line number="13" hits="1"/></lines></class>
    <class name="Domain.Entities.Alumno" filename="Domain/Entities/Alumno.cs"><lines><line number="5" hits="0"/></lines></class>
  </classes></package></packages></coverage>`;

  const grupo = 'backend/SistemaEscolarBack/Domain/Entities/GrupoHorario.cs';

  test('agrega líneas por archivo sin duplicar las de métodos', () => {
    const report = parseCobertura(xml);
    expect(report.sources).toEqual(['/repo/backend/SistemaEscolarBack/']);
    const lines = report.files.find((f) => f.filename.endsWith('GrupoHorario.cs'))!.lines;
    expect([...lines.entries()]).toEqual([[10, true], [11, true], [12, false], [13, true]]);
  });

  test('archivo nuevo: cuentan todas sus líneas ejecutables', () => {
    expect(computeChangedCoverage(parseCobertura(xml), [{ path: grupo, lines: null }], '/repo').pct).toBe(75);
  });

  test('archivo modificado: solo cuentan las líneas cambiadas (diff coverage)', () => {
    expect(computeChangedCoverage(parseCobertura(xml), [{ path: grupo, lines: new Set([10, 11, 50]) }], '/repo').pct).toBe(100);
    expect(computeChangedCoverage(parseCobertura(xml), [{ path: grupo, lines: new Set([12]) }], '/repo').pct).toBe(0);
    expect(computeChangedCoverage(parseCobertura(xml), [{ path: grupo, lines: new Set([99]) }], '/repo').pct).toBeNull();
  });

  test('archivos fuera del reporte no cuentan', () => {
    expect(computeChangedCoverage(parseCobertura(xml), [{ path: 'backend/SistemaEscolarBack/Domain/Entities/Inexistente.cs', lines: null }], '/repo').pct).toBeNull();
  });
});

describe('reporte QA', () => {
  test('nace PENDING y solo pasa la validación cuando el agente QA lo completa', () => {
    const spec = buildInitialState('cupo', 'backend', 'Reinscripcion', null);
    const report = renderReport(spec, [{ name: 'Pruebas y cobertura (backend)', result: 'PASS', detail: '90%' }]);
    expect(report).toContain('RESULTADO_AUTOMATICO: PASS');
    expect(report).not.toContain('HTML semántico');
    expect(validateArtifactContent(report, 'qa').valid).toBeFalse();
    const completed = report.replace(/\[PENDIENTE\]/g, '[PASSED]').replace('status: PENDING', 'status: PASSED');
    expect(validateArtifactContent(completed, 'qa').valid).toBeTrue();
  });
});
