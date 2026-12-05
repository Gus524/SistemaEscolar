import { describe, expect, test } from 'bun:test';
import { buildTestCommand } from '../test-scoped';

describe('test-scoped', () => {
  test('backend unit filtra por contexto en el proyecto de pruebas unitarias real', () => {
    const cmd = buildTestCommand({ scope: 'backend', type: 'unit', bc: 'Reinscripcion' }, '/repo');
    expect(cmd.cmd).toBe('dotnet');
    expect(cmd.args).toEqual([
      'test',
      'backend/SistemaEscolarBack/SistemaEscolar.UnitTests/SistemaEscolar.UnitTests.csproj',
      '-nologo',
      '--filter',
      'FullyQualifiedName~.Reinscripcion.',
    ]);
  });

  test('backend exige --bc salvo para pruebas de arquitectura', () => {
    expect(() => buildTestCommand({ scope: 'backend', type: 'unit' })).toThrow('--bc=<Contexto> es obligatorio');
    expect(buildTestCommand({ scope: 'backend', type: 'architecture' }).args[1]).toContain('SistemaEscolar.ArchitectureTests');
  });

  test('integration y all usan el proyecto y la solución reales', () => {
    expect(buildTestCommand({ scope: 'backend', type: 'integration', bc: 'Auth' }).args[1]).toContain('SistemaEscolar.IntegrationTests');
    expect(buildTestCommand({ scope: 'backend', type: 'all', bc: 'Auth' }).args[1]).toBe('backend/SistemaEscolarBack/SistemaEscolarBack.sln');
  });

  test('frontend usa ng test sin Nx y acota por carpeta de contexto', () => {
    const cmd = buildTestCommand({ scope: 'frontend', type: 'unit', bc: 'horario' }, '/repo');
    expect(cmd.cmd).toBe('bunx');
    expect(cmd.args).toEqual(['ng', 'test', '--watch=false', '--include=src/app/**/horario/**/*.spec.ts']);
    expect(cmd.cwd).toBe('/repo/frontend/SistemaEscolarFront');
  });

  test('rechaza un --bc con caracteres peligrosos', () => {
    expect(() => buildTestCommand({ scope: 'backend', type: 'unit', bc: 'X;rm' })).toThrow('--bc inválido');
  });

  test('CLI: sin --bc falla con uso; --dry-run imprime el comando sin ejecutarlo', () => {
    const noBc = Bun.spawnSync(['bun', 'run', 'scripts/sdd/test-scoped.ts']);
    expect(noBc.exitCode).toBe(1);
    expect(noBc.stderr.toString()).toContain('Uso: bun run test:scoped');

    const dry = Bun.spawnSync(['bun', 'run', 'scripts/sdd/test-scoped.ts', '--bc=Inicio', '--dry-run']);
    expect(dry.exitCode).toBe(0);
    expect(dry.stdout.toString()).toContain('(dry-run) dotnet test');
  });
});
