import { describe, expect, test } from 'bun:test';
import { validateAgentFormat, validateClaudeAgent, validateSkillFormat } from '../validate-formats';
import { validateOddContent } from '../validate-odd';
import { validateAgentScriptUsage } from '../validate-sdd-script-usage';

const root = process.cwd();

describe('linter ODD', () => {
  test('acepta skills en español', () => {
    const skill = `---\nname: x\ndescription: Hace algo. Úsala cuando necesites X.\n---\n# X\n## Cuándo usar esta skill\n- a\n## Cómo usarla\n- b\n`;
    expect(validateSkillFormat('x/SKILL.md', skill)).toEqual([]);
  });

  test('detecta referencias rotas a skills o knowledge en agentes canónicos', () => {
    const agent = `---\nname: a\ndescription: d\nskills:\n  - /.agents/skills/ubiquitous-language\n  - /.agents/skills/no-existe\nknowledge:\n  - /.agents/rules/global-orchestration.md\n  - /.agents/knowledge/fantasma.md\n---\n# A\n`;
    const errors = validateAgentFormat('.agents/agents/a.md', agent, root).filter((e) => e.rule === 'agent-broken-reference');
    expect(errors.map((e) => e.message)).toEqual([
      "Agent references '/.agents/skills/no-existe', which does not exist.",
      "Agent references '/.agents/knowledge/fantasma.md', which does not exist.",
    ]);
  });

  test('rechaza fases inexistentes y términos del proyecto anterior', () => {
    const errors = validateOddContent('r.md', 'Avanza a la Fase 6.\nUsa Mapperly.\nFase 4: cierre.');
    expect(errors.map((e) => e.rule)).toEqual(['odd-invalid-phase', 'odd-legacy-reference']);
    expect(errors[0].file).toBe('r.md:1');
  });

  test('subagente de Claude Code: debe envolver un agente canónico existente', () => {
    const ok = `---\nname: explorer\ndescription: d\ntools: Read, Grep, Glob\nmodel: haiku\n---\nSigue /.agents/agents/explorer.md al pie de la letra.\n`;
    expect(validateClaudeAgent('.claude/agents/explorer.md', ok, root)).toEqual([]);

    const noCanon = ok.replace('name: explorer', 'name: inventado');
    expect(validateClaudeAgent('.claude/agents/inventado.md', noCanon, root).map((e) => e.rule)).toContain('claude-agent-no-canonical');

    const noRef = ok.replace('Sigue /.agents/agents/explorer.md al pie de la letra.', 'Haz lo que quieras.');
    expect(validateClaudeAgent('.claude/agents/explorer.md', noRef, root).map((e) => e.rule)).toContain('claude-agent-not-delegating');

    const badModel = ok.replace('model: haiku', 'model: flash');
    expect(validateClaudeAgent('.claude/agents/explorer.md', badModel, root).map((e) => e.rule)).toContain('claude-agent-invalid-model');
  });

  test('el aviso de pruebas no acotadas solo aplica a agentes; los scripts no registrados en cualquier documento', () => {
    const registered = new Set(['test:scoped']);
    expect(validateAgentScriptUsage('.agents/rules/r.md', 'El hook bloquea dotnet test directo.', registered)).toEqual([]);
    expect(validateAgentScriptUsage('.agents/rules/r.md', 'Ejecuta bun run inventado:x', registered).map((e) => e.rule)).toEqual(['sdd-unregistered-script']);
  });
});
