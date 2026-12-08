import { describe, expect, test } from 'bun:test';
import type { ChangedFile } from '../lib/common';
import { checkAdrGate } from '../spec-archive';
import { contextDirOf, detectArchImpact, layerOf } from '../detect-arch-impact';

const B = 'backend/SistemaEscolarBack';
const F = 'frontend/SistemaEscolarFront/src/app';

function impact(files: (string | ChangedFile)[], diffText = '', existing: string[] = []) {
  return detectArchImpact({
    files: files.map((f) => (typeof f === 'string' ? { path: f, status: 'M' as const } : f)),
    diffText,
    existsAtBase: (dir) => existing.includes(dir),
  });
}

const ids = (report: ReturnType<typeof impact>) => report.signals.map((s) => s.id);

describe('adr:check (detect-arch-impact)', () => {
  test('bugfix dentro de un agregado y su prueba: ADR_OPTIONAL', () => {
    const report = impact([`${B}/Domain/Entities/GrupoHorario.cs`, `${B}/SistemaEscolar.UnitTests/Domain/Reinscripcion/GrupoHorarioTests.cs`]);
    expect(report.verdict).toBe('ADR_OPTIONAL');
  });

  test('Domain + Application (2 capas) sigue siendo opcional', () => {
    const report = impact([`${B}/Domain/Entities/GrupoHorario.cs`, `${B}/Application/Features/Reinscripcion/Commands/X/XHandler.cs`]);
    expect(report.verdict).toBe('ADR_OPTIONAL');
  });

  test('tres capas del backend a la vez: capas', () => {
    const report = impact([`${B}/Domain/A.cs`, `${B}/Application/B.cs`, `${B}/Persistence/Repository/C.cs`]);
    expect(ids(report)).toContain('capas');
    expect(report.verdict).toBe('ADR_REQUIRED');
  });

  test('backend + frontend a la vez: capas', () => {
    expect(ids(impact([`${B}/Domain/A.cs`, `${F}/features/alumno/horario/pages/p.ts`]))).toContain('capas');
  });

  test('csproj, sln, package.json o angular.json: dependencias', () => {
    expect(ids(impact([`${B}/Domain/Domain.csproj`]))).toEqual(['dependencias']);
    expect(ids(impact(['frontend/SistemaEscolarFront/angular.json']))).toEqual(['dependencias']);
  });

  test('puertos de Application y barriles del frontend: puertos', () => {
    expect(ids(impact([`${B}/Application/Interfaces/IReinscripcionRepository.cs`]))).toEqual(['puertos']);
    expect(ids(impact([`${F}/core/services/horario/index.ts`]))).toEqual(['puertos']);
  });

  test('DbContext, migraciones o filtros globales en el diff: persistencia', () => {
    expect(ids(impact([`${B}/Persistence/Migrations/2026_X.cs`]))).toContain('persistencia');
    expect(ids(impact([`${B}/Persistence/Repository/R.cs`], '+        q = q.IgnoreQueryFilters();'))).toContain('persistencia');
  });

  test('archivos de gobernanza: gobernanza; specs/ se ignora', () => {
    expect(ids(impact(['.agents/rules/global-orchestration.md', 'CLAUDE.md']))).toEqual(['gobernanza']);
    expect(ids(impact(['.gemini/settings.json', 'GEMINI.md', '.githooks/pre-commit', '.github/copilot-instructions.md']))).toEqual(['gobernanza']);
    expect(impact(['specs/cupo/intent.md']).verdict).toBe('ADR_OPTIONAL');
  });

  test('carpeta de contexto nueva: nuevo-contexto; carpeta existente no', () => {
    const file = { path: `${B}/Application/Features/Becas/Commands/Solicitar/SolicitarCommand.cs`, status: 'A' as const };
    expect(ids(impact([file]))).toContain('nuevo-contexto');
    expect(ids(impact([file], '', [`${B}/Application/Features/Becas`]))).not.toContain('nuevo-contexto');
  });

  test('layerOf y contextDirOf', () => {
    expect(layerOf(`${B}/WebApi/Controllers/v1/X.cs`)).toBe('WebApi');
    expect(layerOf(`${B}/SistemaEscolar.UnitTests/X.cs`)).toBeNull();
    expect(contextDirOf(`${F}/features/alumno/reinscripcion/pages/p.ts`)).toBe(`${F}/features/alumno/reinscripcion`);
  });
});

describe('compuerta de ADR en spec:archive', () => {
  const adrPath = '.agents/memory/adrs/ADR-001-cupo.md';
  const adr = `# ADR-001: Cupo en el dominio\n\n## Contexto\n${'x '.repeat(80)}\n\n## Decisión\nd\n\n## Consecuencias\nc\n`;
  const required = { verdict: 'ADR_REQUIRED' as const, base: null, changed_files: 1, signals: [] };

  test('ADR_OPTIONAL pasa sin ADR', () => {
    expect(checkAdrGate({ ...required, verdict: 'ADR_OPTIONAL' }, [], () => null).ok).toBeTrue();
  });

  test('ADR_REQUIRED sin ADR ni justificación se bloquea', () => {
    const result = checkAdrGate(required, [], () => null);
    expect(result.ok).toBeFalse();
    expect(result.message).toContain('No hay ningún ADR nuevo o modificado');
  });

  test('ADR válido pero fuera del índice se bloquea; referenciado pasa', () => {
    const changed = [{ path: adrPath, status: 'A' as const }];
    expect(checkAdrGate(required, changed, (p) => (p === adrPath ? adr : '# Índice')).ok).toBeFalse();
    const ok = checkAdrGate(required, changed, (p) => (p === adrPath ? adr : '- [ADR-001](ADR-001-cupo.md)'));
    expect(ok.ok).toBeTrue();
    expect(ok.adrFiles).toEqual([adrPath]);
  });

  test('justificación humana suficiente permite cerrar sin ADR', () => {
    expect(checkAdrGate(required, [], () => null, 'corto').ok).toBeFalse();
    expect(checkAdrGate(required, [], () => null, 'Solo cambia documentación del entorno').ok).toBeTrue();
  });
});
