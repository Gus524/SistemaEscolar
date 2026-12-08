import { describe, expect, test } from 'bun:test';
import fs from 'node:fs';
import path from 'node:path';
import { evaluateEdit } from '../hooks/guard-edit';
import { buildInitialState, type ActiveSpecState } from '../spec-init';
import { contextFiles, summarize } from '../telemetry-report';
import { makeStateRoot, removeDir } from './helpers';

const B = 'backend/SistemaEscolarBack';
const DOMAIN = `${B}/Domain/Entities/GrupoHorario.cs`;
const TEST = `${B}/SistemaEscolar.UnitTests/Domain/Reinscripcion/GrupoHorarioTests.cs`;
const SPEC_FE = 'frontend/SistemaEscolarFront/src/app/core/services/horario/horario-api.spec.ts';

function spec(phase: number, red = false): ActiveSpecState {
  return { ...buildInitialState('cupo', 'backend', 'Reinscripcion', null), current_phase: phase, tdd: red ? { red_at: 'r', oracles: {} } : undefined };
}

const allowed = (file: string, agent: string | undefined, s: ActiveSpecState | null, maintenance = false) => evaluateEdit(file, agent, s, maintenance).allow;

describe('guard-edit: quién puede escribir qué', () => {
  test('los controles del entorno no los edita ningún agente (salvo mantenimiento humano)', () => {
    for (const file of [
      '.sdd/active_spec.json',
      '.claude/settings.json',
      'CLAUDE.md',
      '.gemini/settings.json',
      'GEMINI.md',
      '.githooks/pre-commit',
      '.github/copilot-instructions.md',
      'scripts/sdd/tdd.ts',
      `${B}/SistemaEscolar.ArchitectureTests/ReglaDeDependenciaTests.cs`,
    ]) {
      expect(allowed(file, 'tactical-ddd-modeler', spec(2, true))).toBeFalse();
      expect(allowed(file, undefined, null)).toBeFalse();
    }
    expect(allowed('scripts/sdd/tdd.ts', undefined, null, true)).toBeTrue();
    expect(allowed('.gemini/settings.json', undefined, null, true)).toBeTrue();
  });

  test('sin tarea activa no se toca código de la app; documentación sí', () => {
    expect(evaluateEdit(DOMAIN, undefined, null).reason).toContain('No hay una tarea ODD activa');
    expect(allowed('docs/odd/README.md', undefined, null)).toBeTrue();
    expect(allowed('.agents/memory/global-lessons-learned.md', undefined, null)).toBeTrue();
  });

  test('fases 0 y 1: solo specs, nada de código', () => {
    expect(allowed('specs/cupo/intent.md', undefined, spec(1))).toBeTrue();
    expect(evaluateEdit(DOMAIN, 'tactical-ddd-modeler', spec(1)).reason).toContain('antes de la aprobación humana 1');
  });

  test('fase 2 RED: el agente QA/TDD solo escribe pruebas', () => {
    expect(allowed(TEST, 'domain-quality-testing-expert', spec(2))).toBeTrue();
    expect(allowed(SPEC_FE, 'frontend-qa-expert', spec(2))).toBeTrue();
    expect(allowed(DOMAIN, 'domain-quality-testing-expert', spec(2))).toBeFalse();
  });

  test('fase 2 GREEN: el implementador no toca pruebas, no se adelanta a RED y no sale de su capa', () => {
    expect(evaluateEdit(DOMAIN, 'tactical-ddd-modeler', spec(2, false)).reason).toContain('no se implementa antes de RED');
    expect(allowed(DOMAIN, 'tactical-ddd-modeler', spec(2, true))).toBeTrue();
    expect(evaluateEdit(TEST, 'tactical-ddd-modeler', spec(2, true)).reason).toContain('oráculos inmutables');
    expect(allowed('frontend/SistemaEscolarFront/src/app/x.ts', 'tactical-ddd-modeler', spec(2, true))).toBeFalse();
  });

  test('el orquestador (sesión principal) nunca escribe código ni pruebas', () => {
    expect(evaluateEdit(DOMAIN, undefined, spec(2, true)).reason).toContain('El orquestador no escribe código');
    expect(allowed(TEST, undefined, spec(2, true))).toBeFalse();
  });

  test('fases 3 y 4: el código queda congelado; el reporte QA solo lo edita el agente QA', () => {
    expect(evaluateEdit(DOMAIN, 'tactical-ddd-modeler', spec(3, true)).reason).toContain('retrocede a la Fase 2');
    expect(allowed('specs/cupo/reports/qa-report.md', 'domain-quality-testing-expert', spec(3, true))).toBeTrue();
    expect(allowed('specs/cupo/reports/qa-report.md', undefined, spec(3, true))).toBeFalse();
    expect(allowed('.agents/memory/adrs/ADR-002-x.md', undefined, spec(4, true))).toBeTrue();
  });

  test('el explorer es de solo lectura', () => {
    expect(allowed('specs/cupo/explorer-report.md', 'explorer', spec(1))).toBeFalse();
  });

  test('CLI con formato de Claude Code: bloquea con exit 2 y registra telemetría', () => {
    const root = makeStateRoot();
    const payload = { tool_name: 'Edit', tool_input: { file_path: path.resolve(DOMAIN) }, cwd: process.cwd() };
    const proc = Bun.spawnSync(['bun', 'run', 'scripts/sdd/hooks/guard-edit.ts'], {
      env: { ...process.env, ODD_STATE_ROOT: root, CLAUDE_PROJECT_DIR: process.cwd() },
      stdin: new TextEncoder().encode(JSON.stringify(payload)),
    });
    const log = fs.readFileSync(path.join(root, '.sdd', 'telemetry.jsonl'), 'utf8');
    removeDir(root);
    expect(proc.exitCode).toBe(2);
    expect(proc.stderr.toString()).toContain('No hay una tarea ODD activa');
    expect(JSON.parse(log.trim()).event).toBe('blocked');
  });

  test('CLI con formato de Gemini CLI: soporta tool_input.path y GEMINI_PROJECT_DIR', () => {
    const root = makeStateRoot();
    const payload = { tool_name: 'write_file', tool_input: { path: path.resolve(DOMAIN) }, cwd: process.cwd() };
    const proc = Bun.spawnSync(['bun', 'run', 'scripts/sdd/hooks/guard-edit.ts'], {
      env: { ...process.env, ODD_STATE_ROOT: root, CLAUDE_PROJECT_DIR: '', GEMINI_PROJECT_DIR: process.cwd() },
      stdin: new TextEncoder().encode(JSON.stringify(payload)),
    });
    const log = fs.readFileSync(path.join(root, '.sdd', 'telemetry.jsonl'), 'utf8');
    removeDir(root);
    expect(proc.exitCode).toBe(2);
    expect(proc.stderr.toString()).toContain('No hay una tarea ODD activa');
    expect(JSON.parse(log.trim()).tool).toBe('write_file');
  });

  test('CLI con formato agnóstico (toolCall): responde JSON con decisión allow/deny', () => {
    const root = makeStateRoot();
    const deniedProc = Bun.spawnSync(['bun', 'run', 'scripts/sdd/hooks/guard-edit.ts'], {
      env: { ...process.env, ODD_STATE_ROOT: root, ODD_PROJECT_DIR: process.cwd() },
      stdin: new TextEncoder().encode(JSON.stringify({ toolCall: { name: 'edit_file', args: { Path: path.resolve(DOMAIN) } } })),
    });
    const allowedProc = Bun.spawnSync(['bun', 'run', 'scripts/sdd/hooks/guard-edit.ts'], {
      env: { ...process.env, ODD_STATE_ROOT: root, ODD_PROJECT_DIR: process.cwd() },
      stdin: new TextEncoder().encode(JSON.stringify({ toolCall: { name: 'edit_file', args: { Path: path.resolve('docs/odd/README.md') } } })),
    });
    removeDir(root);
    expect(deniedProc.exitCode).toBe(0);
    expect(JSON.parse(deniedProc.stdout.toString()).decision).toBe('deny');
    expect(allowedProc.exitCode).toBe(0);
    expect(JSON.parse(allowedProc.stdout.toString()).decision).toBe('allow');
  });

  test('CLI usa ODD_AGENT_ROLE como respaldo cuando el cliente no envía agent_type', () => {
    const root = makeStateRoot();
    fs.mkdirSync(path.join(root, '.sdd'), { recursive: true });
    fs.writeFileSync(path.join(root, '.sdd', 'active_spec.json'), JSON.stringify(spec(2, false)));
    const payload = { tool_name: 'write_file', tool_input: { path: path.resolve(TEST) }, cwd: process.cwd() };
    const withoutRole = Bun.spawnSync(['bun', 'run', 'scripts/sdd/hooks/guard-edit.ts'], {
      env: { ...process.env, ODD_STATE_ROOT: root, ODD_PROJECT_DIR: process.cwd(), ODD_AGENT_ROLE: '' },
      stdin: new TextEncoder().encode(JSON.stringify(payload)),
    });
    const withRole = Bun.spawnSync(['bun', 'run', 'scripts/sdd/hooks/guard-edit.ts'], {
      env: { ...process.env, ODD_STATE_ROOT: root, ODD_PROJECT_DIR: process.cwd(), ODD_AGENT_ROLE: 'domain-quality-testing-expert' },
      stdin: new TextEncoder().encode(JSON.stringify(payload)),
    });
    removeDir(root);
    expect(withoutRole.exitCode).toBe(2);
    expect(withRole.exitCode).toBe(0);
  });

  test('CLI desde un subdirectorio en payload.cwd no pierde el prefijo del repo ni evade el bloqueo', () => {
    const root = makeStateRoot();
    const env = { ...process.env, ODD_STATE_ROOT: root, ODD_PROJECT_DIR: '', CLAUDE_PROJECT_DIR: '', GEMINI_PROJECT_DIR: '' };
    const appFromSubdir = Bun.spawnSync(['bun', 'run', 'scripts/sdd/hooks/guard-edit.ts'], {
      env,
      stdin: new TextEncoder().encode(
        JSON.stringify({ tool_name: 'write_file', tool_input: { path: path.resolve(DOMAIN) }, cwd: path.resolve(B) }),
      ),
    });
    const protectedFromSubdir = Bun.spawnSync(['bun', 'run', 'scripts/sdd/hooks/guard-edit.ts'], {
      env,
      stdin: new TextEncoder().encode(
        JSON.stringify({ tool_name: 'write_file', tool_input: { path: 'sdd/hooks/guard-edit.ts' }, cwd: path.resolve('scripts') }),
      ),
    });
    removeDir(root);
    expect(appFromSubdir.exitCode).toBe(2);
    expect(protectedFromSubdir.exitCode).toBe(2);
  });

  test('CLI con ruta lógica vía symlink (p. ej. /home -> /var/home) y subdirectorio en cwd bloquea igual', () => {
    const root = makeStateRoot();
    const linkHolder = makeStateRoot();
    const repoLink = path.join(linkHolder, 'repo-symlink');
    fs.symlinkSync(process.cwd(), repoLink);

    const env = { ...process.env, ODD_STATE_ROOT: root, ODD_PROJECT_DIR: '', CLAUDE_PROJECT_DIR: '', GEMINI_PROJECT_DIR: '' };
    const absViaLink = Bun.spawnSync(['bun', 'run', 'scripts/sdd/hooks/guard-edit.ts'], {
      env,
      stdin: new TextEncoder().encode(
        JSON.stringify({ tool_name: 'write_file', tool_input: { path: path.join(repoLink, DOMAIN) }, cwd: path.join(repoLink, B) }),
      ),
    });
    const relNewFileViaLink = Bun.spawnSync(['bun', 'run', 'scripts/sdd/hooks/guard-edit.ts'], {
      env,
      stdin: new TextEncoder().encode(
        JSON.stringify({ tool_name: 'write_file', tool_input: { path: 'Domain/Entities/NuevoArchivoNoExiste.cs' }, cwd: path.join(repoLink, B) }),
      ),
    });
    const protectedViaLink = Bun.spawnSync(['bun', 'run', 'scripts/sdd/hooks/guard-edit.ts'], {
      env,
      stdin: new TextEncoder().encode(
        JSON.stringify({ tool_name: 'write_file', tool_input: { path: 'sdd/hooks/guard-edit.ts' }, cwd: path.join(repoLink, 'scripts') }),
      ),
    });
    removeDir(root);
    removeDir(linkHolder);
    expect(absViaLink.exitCode).toBe(2);
    expect(relNewFileViaLink.exitCode).toBe(2);
    expect(protectedViaLink.exitCode).toBe(2);
  });
});

describe('telemetría', () => {
  test('resume acciones por agente, lecturas fuera de context.md y bloqueos', () => {
    const context = contextFiles('| `backend/SistemaEscolarBack/Domain/Entities/GrupoHorario.cs` | 0.31 |');
    const entries = [
      { at: '', spec: 'cupo', phase: 1, event: 'tool' as const, tool: 'Read', agent: 'explorer', target: DOMAIN },
      { at: '', spec: 'cupo', phase: 1, event: 'tool' as const, tool: 'Read', agent: 'explorer', target: `${B}/Domain/Entities/Alumno.cs` },
      { at: '', spec: 'cupo', phase: 2, event: 'blocked' as const, tool: 'Edit', agent: 'tactical-ddd-modeler', target: TEST, reason: 'oráculo' },
    ];
    const s = summarize(entries, context);
    expect(s.total).toBe(2);
    expect(s.byAgent.explorer.Read).toBe(2);
    expect(s.outside).toEqual([`${B}/Domain/Entities/Alumno.cs`]);
    expect(s.blocked).toHaveLength(1);
  });
});
