import fs from 'node:fs';
import path from 'node:path';
import { readActiveSpec, resolveStatePath } from './spec-init';

export interface ValidationResult {
  valid: boolean;
  error?: string;
}

export const ARTIFACT_TYPES = ['explorer', 'intent', 'qa', 'adr'] as const;
export type ArtifactType = (typeof ARTIFACT_TYPES)[number];

export const MAX_CODE_BLOCK_LINES = 15;
const IMPLEMENTATION_LANGS = /^(cs|csharp|c#|ts|typescript|js|javascript|html|scss|css|sql)$/i;
const IMPLEMENTATION_LOGIC = /\b(if|else|return|foreach|for|while|await|switch|throw)\b|\bnew\s+\w+\s*\(|=>\s*\{/;

const SKILL_ROOTS = ['.agents/skills', 'backend/.agents/skills', 'frontend/.agents/skills'];

/** Nombres de las skills que existen en el repositorio (carpetas con SKILL.md). */
export function listKnownSkills(root: string = process.cwd()): string[] {
  const names: string[] = [];
  for (const rel of SKILL_ROOTS) {
    const dir = path.join(root, rel);
    if (!fs.existsSync(dir)) continue;
    for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
      if (entry.isDirectory() && fs.existsSync(path.join(dir, entry.name, 'SKILL.md'))) names.push(entry.name);
    }
  }
  return names;
}

interface CodeBlock {
  lang: string;
  lines: string[];
}

export function extractCodeBlocks(content: string): CodeBlock[] {
  const blocks: CodeBlock[] = [];
  const regex = /```([^\n`]*)\n([\s\S]*?)```/g;
  let match: RegExpExecArray | null;
  while ((match = regex.exec(content)) !== null) {
    blocks.push({ lang: match[1].trim(), lines: match[2].split('\n').filter((l) => l.trim().length > 0) });
  }
  return blocks;
}

/** Texto de una sección `## ...` cuyo título cumple el patrón, hasta el siguiente `## `. */
export function sectionBody(content: string, titlePattern: RegExp): string | null {
  const lines = content.split('\n');
  const start = lines.findIndex((l) => /^##\s+/.test(l) && titlePattern.test(l));
  if (start === -1) return null;
  const rest = lines.slice(start + 1);
  const end = rest.findIndex((l) => /^##\s+/.test(l));
  return (end === -1 ? rest : rest.slice(0, end)).join('\n');
}

function fail(error: string): ValidationResult {
  return { valid: false, error };
}

export function validateIntent(content: string, artifactPath: string, knownSkills: string[]): ValidationResult {
  const required: [string, RegExp][] = [
    ['## 1. Objetivo y Alcance', /objetivo/i],
    ['## 2. Invariantes y Reglas de Negocio', /invariantes/i],
    ['## 4. Skills Aplicables', /skills/i],
    ['## 5. Criterios de Aceptación', /criterios\s+de\s+aceptaci[oó]n/i],
  ];
  const missing = required.filter(([, pattern]) => sectionBody(content, pattern) === null).map(([title]) => title);
  if (missing.length > 0) return fail(`ERROR: intent '${artifactPath}' no tiene las secciones obligatorias: ${missing.join(', ')}`);

  const invariantes = sectionBody(content, /invariantes/i)!;
  if (!/^\s*[-*]\s+\S/m.test(invariantes)) {
    return fail(`ERROR: intent '${artifactPath}': la sección de invariantes no tiene ninguna regla en lista.`);
  }

  const skillsSection = sectionBody(content, /skills/i)!;
  const referenced = knownSkills.filter((name) => skillsSection.includes(name));
  if (referenced.length === 0) {
    return fail(
      `ERROR: intent '${artifactPath}': la sección de skills no referencia ninguna skill existente. Disponibles: ${knownSkills.join(', ')}`,
    );
  }

  const criterios = sectionBody(content, /criterios\s+de\s+aceptaci[oó]n/i)!;
  if (!/^\s*-\s*\[[ xX]\]\s+\S/m.test(criterios)) {
    return fail(`ERROR: intent '${artifactPath}': los criterios de aceptación deben ser casillas '- [ ] ...'.`);
  }

  for (const block of extractCodeBlocks(content)) {
    if (block.lines.length > MAX_CODE_BLOCK_LINES) {
      return fail(
        `ERROR: intent '${artifactPath}' contiene un bloque de código de ${block.lines.length} líneas (máximo ${MAX_CODE_BLOCK_LINES}). intent.md define el QUÉ; el CÓMO está en las skills.`,
      );
    }
    if (IMPLEMENTATION_LANGS.test(block.lang) && block.lines.some((l) => IMPLEMENTATION_LOGIC.test(l))) {
      return fail(
        `ERROR: intent '${artifactPath}' contiene lógica de implementación en un bloque '${block.lang}'. Solo se permiten firmas en "Contratos de Frontera".`,
      );
    }
  }
  return { valid: true };
}

export function validateArtifactContent(
  content: string,
  artifactType: string,
  artifactPath = 'artifact.md',
  knownSkills: string[] = [],
): ValidationResult {
  if (!content || content.trim().length === 0) return fail(`ERROR: el artefacto está vacío: ${artifactPath}`);

  switch (artifactType.toLowerCase()) {
    case 'explorer': {
      const missing = ['## SUMMARY', '## TELEMETRY'].filter((h) => !content.includes(h));
      if (missing.length > 0) return fail(`ERROR: reporte del explorer '${artifactPath}' sin encabezados: ${missing.join(', ')}`);
      return { valid: true };
    }
    case 'intent':
      return validateIntent(content, artifactPath, knownSkills);
    case 'qa': {
      const status = content.match(/^status:\s*"?([A-Z]+)"?/m)?.[1];
      if (!status) return fail(`ERROR: reporte QA '${artifactPath}' sin línea 'status:'.`);
      if (status !== 'PASSED') return fail(`ERROR: reporte QA '${artifactPath}' tiene status ${status}; se requiere PASSED.`);
      if (/\[PENDIENTE\]/.test(content)) return fail(`ERROR: reporte QA '${artifactPath}' tiene puntos de auditoría [PENDIENTE].`);
      return { valid: true };
    }
    case 'adr': {
      const missing = ['# ADR-', '## Contexto', '## Decisión', '## Consecuencias'].filter((h) => !content.includes(h));
      if (missing.length > 0) return fail(`ERROR: ADR '${artifactPath}' sin encabezados obligatorios: ${missing.join(', ')}`);
      if (content.length < 200) return fail(`ERROR: ADR '${artifactPath}' demasiado corto (< 200 caracteres).`);
      return { valid: true };
    }
    default:
      return fail(`ERROR: tipo de artefacto desconocido '${artifactType}'. Tipos válidos: ${ARTIFACT_TYPES.join(', ')}`);
  }
}

/** Valida un archivo; acepta alias `explorer`, `intent` y `qa` resueltos desde la spec activa. */
export function verifyArtifactFile(target: string, explicitType?: string): ValidationResult {
  let artifactPath = target;
  let artifactType = explicitType ?? target;
  const spec = readActiveSpec();
  const aliases: Record<string, string | undefined> = {
    explorer: spec?.explorer_report,
    intent: spec?.intent_file,
    qa: spec?.qa_report,
  };
  if (!explicitType && target in aliases) {
    if (!aliases[target]) return fail(`ERROR: el alias '${target}' requiere una spec activa.`);
    artifactPath = resolveStatePath(aliases[target]!);
    artifactType = target;
  }
  if (!fs.existsSync(artifactPath)) return fail(`ERROR: el artefacto no existe: ${artifactPath}`);
  return validateArtifactContent(fs.readFileSync(artifactPath, 'utf8'), artifactType, artifactPath, listKnownSkills());
}

function main() {
  const [target, type] = process.argv.slice(2);
  if (!target) {
    console.error('Uso: bun run verify:artifact <explorer|intent|qa> | bun run verify:artifact <ruta> <explorer|intent|qa|adr>');
    process.exit(1);
  }
  const result = verifyArtifactFile(target, type);
  if (!result.valid) {
    console.error(result.error);
    process.exit(1);
  }
  console.log(`OK: artefacto válido (${type ?? target}).`);
}

if (import.meta.main) {
  main();
}
