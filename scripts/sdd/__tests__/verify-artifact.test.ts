import { describe, expect, test } from 'bun:test';
import { listKnownSkills, validateArtifactContent } from '../verify-artifact';
import { VALID_EXPLORER, VALID_INTENT } from './helpers';

const skills = ['ddd-technical-patterns', 'dotnet-testing-strategy', 'ubiquitous-language'];
const intent = (content: string) => validateArtifactContent(content, 'intent', 'intent.md', skills);

describe('verify-artifact: intent.md (Skill-First)', () => {
  test('acepta un intent completo con firmas sin cuerpo', () => {
    expect(intent(VALID_INTENT)).toEqual({ valid: true });
  });

  test('rechaza si falta una sección obligatoria', () => {
    const result = intent(VALID_INTENT.replace('## 2. Invariantes y Reglas de Negocio', '## 2. Notas'));
    expect(result.valid).toBeFalse();
    expect(result.error).toContain('## 2. Invariantes y Reglas de Negocio');
  });

  test('rechaza si no referencia ninguna skill existente', () => {
    const result = intent(VALID_INTENT.replace('- ddd-technical-patterns\n- dotnet-testing-strategy', '- skill-inventada'));
    expect(result.error).toContain('no referencia ninguna skill existente');
  });

  test('rechaza criterios que no son casillas', () => {
    const result = intent(VALID_INTENT.replace(/- \[ \] /g, '- '));
    expect(result.error).toContain("casillas '- [ ] ...'");
  });

  test('rechaza bloques de código de más de 15 líneas', () => {
    const block = '```csharp\n' + Array.from({ length: 16 }, (_, i) => `public int P${i} { get; }`).join('\n') + '\n```';
    const result = intent(VALID_INTENT.replace('```csharp\npublic void VerificarCupoDisponible();\n```', block));
    expect(result.error).toContain('bloque de código de 16 líneas');
  });

  test('rechaza lógica de implementación aunque el bloque sea corto', () => {
    const logic = '```csharp\npublic void VerificarCupoDisponible()\n{\n    if (Disponibles is null or < 1) throw new InvalidOperationException();\n}\n```';
    const result = intent(VALID_INTENT.replace('```csharp\npublic void VerificarCupoDisponible();\n```', logic));
    expect(result.error).toContain('lógica de implementación');
  });

  test('lista las skills reales del repositorio', () => {
    expect(listKnownSkills()).toEqual(expect.arrayContaining(['ubiquitous-language', 'ddd-technical-patterns', 'angular-signals-reactivity']));
  });
});

describe('verify-artifact: otros tipos', () => {
  test('explorer exige SUMMARY y TELEMETRY', () => {
    expect(validateArtifactContent(VALID_EXPLORER, 'explorer').valid).toBeTrue();
    expect(validateArtifactContent('## SUMMARY\nx', 'explorer').error).toContain('## TELEMETRY');
  });

  test('qa exige status PASSED y ningún punto pendiente', () => {
    expect(validateArtifactContent('status: PENDING', 'qa').error).toContain('status PENDING');
    expect(validateArtifactContent('- [PENDIENTE] algo\nstatus: PASSED', 'qa').error).toContain('[PENDIENTE]');
    expect(validateArtifactContent('- [PASSED] algo\nstatus: PASSED', 'qa').valid).toBeTrue();
  });

  test('adr exige encabezados en español y contenido suficiente', () => {
    const adr = `# ADR-001: Regla de cupo en el dominio\n- **Fecha:** 2026-12-05\n\n## Contexto\n${'texto '.repeat(20)}\n\n## Decisión\nMover la regla.\n\n## Consecuencias\nMenos lógica en handlers.`;
    expect(validateArtifactContent(adr, 'adr').valid).toBeTrue();
    expect(validateArtifactContent(adr.replace('## Decisión', '## Decision'), 'adr').error).toContain('## Decisión');
  });

  test('tipo desconocido y archivo vacío', () => {
    expect(validateArtifactContent('x', 'design').error).toContain('tipo de artefacto desconocido');
    expect(validateArtifactContent('  ', 'intent').error).toContain('vacío');
  });
});
