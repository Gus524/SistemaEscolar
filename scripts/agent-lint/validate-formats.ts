import fs from 'node:fs';
import path from 'node:path';

export interface LintError {
  file: string;
  rule: string;
  message: string;
}

export function parseYamlFrontmatter(content: string): { frontmatter: Record<string, any> | null; body: string } {
  const match = content.match(/^---\r?\n([\s\S]*?)\r?\n---\r?\n([\s\S]*)$/);
  if (!match) {
    return { frontmatter: null, body: content };
  }

  const rawYaml = match[1];
  const body = match[2];
  const frontmatter: Record<string, any> = {};

  let currentKey: string | null = null;
  let currentList: string[] | null = null;

  for (const line of rawYaml.split('\n')) {
    const trimmed = line.trim();
    if (!trimmed || trimmed.startsWith('#')) continue;

    if (trimmed.startsWith('- ') && currentKey) {
      if (!currentList) {
        currentList = [];
        frontmatter[currentKey] = currentList;
      }
      currentList.push(trimmed.substring(2).trim());
      continue;
    }

    const colonIdx = trimmed.indexOf(':');
    if (colonIdx !== -1) {
      const key = trimmed.substring(0, colonIdx).trim();
      const val = trimmed.substring(colonIdx + 1).trim();
      currentKey = key;
      currentList = null;

      if (val) {
        if (val === 'true') frontmatter[key] = true;
        else if (val === 'false') frontmatter[key] = false;
        else frontmatter[key] = val.replace(/^["']|["']$/g, '');
      }
    }
  }

  return { frontmatter, body };
}

/** Referencias de skills/knowledge que no existen en el repositorio. */
export function brokenReferences(frontmatter: Record<string, any>, rootDir: string): string[] {
  const refs = (key: string): string[] => (Array.isArray(frontmatter[key]) ? frontmatter[key] : []);
  const missing: string[] = [];
  for (const skill of refs('skills')) {
    if (!fs.existsSync(path.join(rootDir, skill.replace(/^\/+/, ''), 'SKILL.md'))) missing.push(skill);
  }
  for (const doc of refs('knowledge')) {
    if (!fs.existsSync(path.join(rootDir, doc.replace(/^\/+/, '')))) missing.push(doc);
  }
  return missing;
}

export function validateAgentFormat(filePath: string, content: string, rootDir?: string): LintError[] {
  const errors: LintError[] = [];
  const { frontmatter, body } = parseYamlFrontmatter(content);

  if (!frontmatter) {
    errors.push({
      file: filePath,
      rule: 'agent-frontmatter-missing',
      message: 'Agent prompt file is missing required YAML frontmatter block (--- ... ---).'
    });
    return errors;
  }

  const allowedKeys = new Set([
    'name',
    'mainAgent',
    'subagent',
    'model',
    'description',
    'role',
    'tools',
    'skills',
    'knowledge'
  ]);

  for (const key of Object.keys(frontmatter)) {
    if (!allowedKeys.has(key)) {
      errors.push({
        file: filePath,
        rule: 'agent-invalid-frontmatter-key',
        message: `Agent frontmatter contains non-standard property '${key}'. Allowed keys are: ${Array.from(allowedKeys).join(', ')}`
      });
    }
  }

  if (!frontmatter.name) {
    errors.push({
      file: filePath,
      rule: 'agent-missing-name',
      message: 'Agent frontmatter is missing required property "name".'
    });
  }

  if (!frontmatter.description) {
    errors.push({
      file: filePath,
      rule: 'agent-missing-description',
      message: 'Agent frontmatter is missing required property "description".'
    });
  }

  if (rootDir) {
    for (const ref of brokenReferences(frontmatter, rootDir)) {
      errors.push({ file: filePath, rule: 'agent-broken-reference', message: `Agent references '${ref}', which does not exist.` });
    }
  }

  if (!/^#\s+/m.test(body)) {
    errors.push({
      file: filePath,
      rule: 'agent-missing-title',
      message: 'Agent prompt body is missing required level 1 Markdown title (# Title).'
    });
  }

  return errors;
}

export function validateSkillFormat(filePath: string, content: string): LintError[] {
  const errors: LintError[] = [];
  const { frontmatter, body } = parseYamlFrontmatter(content);

  if (!frontmatter) {
    errors.push({
      file: filePath,
      rule: 'skill-frontmatter-missing',
      message: 'Skill file is missing required YAML frontmatter block (--- ... ---).'
    });
    return errors;
  }

  const allowedKeys = new Set(['name', 'description']);
  for (const key of Object.keys(frontmatter)) {
    if (!allowedKeys.has(key)) {
      errors.push({
        file: filePath,
        rule: 'skill-invalid-frontmatter-key',
        message: `Skill frontmatter contains non-standard property '${key}'. Allowed keys are ONLY: name, description.`
      });
    }
  }

  if (!frontmatter.name) {
    errors.push({
      file: filePath,
      rule: 'skill-missing-name',
      message: 'Skill frontmatter is missing required property "name".'
    });
  }

  if (!frontmatter.description) {
    errors.push({
      file: filePath,
      rule: 'skill-missing-description',
      message: 'Skill frontmatter is missing required property "description".'
    });
  } else {
    const desc = String(frontmatter.description).toLowerCase();
    if (!/(use when|use this skill when|úsala cuando|usar cuando)/.test(desc)) {
      errors.push({
        file: filePath,
        rule: 'skill-description-missing-trigger',
        message: 'Skill description must explicitly declare activation condition using "Use when..." / "Úsala cuando...".'
      });
    }
  }

  if (!/^##\s+(When to use|Cuándo usar)/im.test(body)) {
    errors.push({
      file: filePath,
      rule: 'skill-missing-when-to-use-section',
      message: 'Skill body is missing mandatory section header: "## When to use this skill" / "## Cuándo usar esta skill".'
    });
  }

  if (!/^##\s+(How to use|Cómo usar)/im.test(body)) {
    errors.push({
      file: filePath,
      rule: 'skill-missing-how-to-use-section',
      message: 'Skill body is missing mandatory section header: "## How to use it" / "## Cómo usarla".'
    });
  }

  return errors;
}

export const CLAUDE_MODELS = new Set(['sonnet', 'opus', 'haiku', 'inherit']);
const CANONICAL_AGENT_DIRS = ['.agents/agents', 'backend/.agents/agents', 'frontend/.agents/agents'];

/** Subagente de Claude Code: envoltorio delgado de un agente canónico (fuente única de verdad). */
export function validateClaudeAgent(filePath: string, content: string, rootDir: string): LintError[] {
  const errors: LintError[] = [];
  const { frontmatter, body } = parseYamlFrontmatter(content);
  if (!frontmatter) {
    return [{ file: filePath, rule: 'claude-agent-frontmatter-missing', message: 'Claude Code subagent is missing YAML frontmatter.' }];
  }
  for (const key of ['name', 'description', 'tools']) {
    if (!frontmatter[key]) errors.push({ file: filePath, rule: 'claude-agent-missing-key', message: `Claude Code subagent is missing '${key}'.` });
  }
  if (frontmatter.model && !CLAUDE_MODELS.has(String(frontmatter.model))) {
    errors.push({ file: filePath, rule: 'claude-agent-invalid-model', message: `Model '${frontmatter.model}' must be one of: ${[...CLAUDE_MODELS].join(', ')}.` });
  }
  const canonical = CANONICAL_AGENT_DIRS.map((d) => `${d}/${frontmatter.name}.md`).find((p) => fs.existsSync(path.join(rootDir, p)));
  if (!canonical) {
    errors.push({ file: filePath, rule: 'claude-agent-no-canonical', message: `No canonical agent '${frontmatter.name}.md' exists in ${CANONICAL_AGENT_DIRS.join(', ')}.` });
  } else if (!body.includes(canonical)) {
    errors.push({ file: filePath, rule: 'claude-agent-not-delegating', message: `Body must point to the canonical definition '${canonical}' instead of duplicating it.` });
  }
  if (body.split('\n').length > 40) {
    errors.push({ file: filePath, rule: 'claude-agent-too-long', message: 'Claude Code subagent wrappers must stay under 40 lines; the instructions live in the canonical agent.' });
  }
  return errors;
}

export function validateRuleFormat(filePath: string, content: string): LintError[] {
  const errors: LintError[] = [];
  const { frontmatter } = parseYamlFrontmatter(content);

  if (frontmatter && !frontmatter.description) {
    errors.push({
      file: filePath,
      rule: 'rule-missing-description',
      message: 'Rule frontmatter is missing recommended "description" field.'
    });
  }

  return errors;
}

export function runFormatValidator(rootDir: string = process.cwd()): LintError[] {
  const errors: LintError[] = [];

  function scanDir(dirPath: string) {
    if (!fs.existsSync(dirPath)) return;

    const entries = fs.readdirSync(dirPath, { withFileTypes: true });
    for (const entry of entries) {
      const fullPath = path.join(dirPath, entry.name);
      if (entry.isDirectory()) {
        scanDir(fullPath);
      } else if (entry.isFile() && entry.name.endsWith('.md')) {
        const relPath = path.relative(rootDir, fullPath);
        const content = fs.readFileSync(fullPath, 'utf8');

        if (fullPath.includes(`${path.sep}.claude${path.sep}agents${path.sep}`)) {
          errors.push(...validateClaudeAgent(relPath, content, rootDir));
        } else if (fullPath.includes('/agents/') && !entry.name.startsWith('README')) {
          errors.push(...validateAgentFormat(relPath, content, rootDir));
        } else if (entry.name === 'SKILL.md') {
          errors.push(...validateSkillFormat(relPath, content));
        } else if (fullPath.includes('/rules/')) {
          errors.push(...validateRuleFormat(relPath, content));
        }
      }
    }
  }

  scanDir(path.join(rootDir, '.agents'));
  scanDir(path.join(rootDir, 'backend', '.agents'));
  scanDir(path.join(rootDir, 'frontend', '.agents'));
  scanDir(path.join(rootDir, '.claude', 'agents'));

  return errors;
}
