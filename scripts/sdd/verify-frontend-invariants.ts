import fs from 'node:fs';
import path from 'node:path';
import { changedFilesSince, flag, git, parseArgs, PATHS } from './lib/common';

export interface Violation {
  file: string;
  rule: 'barril' | 'import-profundo' | 'presentacional-con-datos' | 'divitis';
  message: string;
}

export interface FileSystem {
  exists: (relPath: string) => boolean;
  read: (relPath: string) => string | null;
}

const APP = PATHS.frontendApp;
export const MAX_NESTED_DIVS = 3;
const VOID_TAGS = new Set(['area', 'base', 'br', 'col', 'embed', 'hr', 'img', 'input', 'link', 'meta', 'source', 'track', 'wbr']);

/** Carpeta que debe tener barril `index.ts` para este archivo, o null. */
export function barrelDirOf(file: string): string | null {
  const patterns = [
    new RegExp(`^(${APP}/core/(?:services|models)/[^/]+)/`),
    new RegExp(`^(${APP}/core/(?:adapters|guards|enums))/`),
    new RegExp(`^(${APP}/shared/types)/`),
  ];
  for (const pattern of patterns) {
    const match = file.match(pattern);
    if (match) return match[1];
  }
  return null;
}

/** Carpeta-barril a la que apunta un import `@app/...` que entra a un archivo interno, o null. */
export function deepImportTarget(specifier: string): string | null {
  const match =
    specifier.match(/^@app\/(core\/(?:services|models)\/[^/]+)\/.+$/) ??
    specifier.match(/^@app\/(core\/(?:adapters|guards|enums))\/.+$/) ??
    specifier.match(/^@app\/(shared\/types)\/.+$/);
  return match ? `${APP}/${match[1]}` : null;
}

export function importSpecifiers(source: string): string[] {
  return [...source.matchAll(/^\s*import\s[^'"]*['"]([^'"]+)['"]/gm)].map((m) => m[1]);
}

/** Máxima cantidad de `<div>` anidados de forma consecutiva en una plantilla. */
export function maxNestedDivs(html: string): number {
  const stack: { tag: string; run: number }[] = [];
  let max = 0;
  const cleaned = html.replace(/<!--[\s\S]*?-->/g, '');
  for (const match of cleaned.matchAll(/<(\/?)([a-zA-Z][\w-]*)\b[^>]*?(\/?)>/g)) {
    const [, closing, rawTag, selfClosing] = match;
    const tag = rawTag.toLowerCase();
    if (closing) {
      const idx = stack.map((s) => s.tag).lastIndexOf(tag);
      if (idx !== -1) stack.length = idx;
      continue;
    }
    if (selfClosing || VOID_TAGS.has(tag)) continue;
    const parent = stack[stack.length - 1];
    const run = tag === 'div' ? (parent?.tag === 'div' ? parent.run + 1 : 1) : 0;
    max = Math.max(max, run);
    stack.push({ tag, run });
  }
  return max;
}

function inlineTemplates(source: string): string[] {
  return [...source.matchAll(/template\s*:\s*`([\s\S]*?)`/g)].map((m) => m[1]);
}

function isPresentational(file: string): boolean {
  return file.startsWith(`${APP}/shared/ui/`) || /\/components?\//.test(file);
}

export function checkFrontendInvariants(files: string[], fsys: FileSystem): Violation[] {
  const violations: Violation[] = [];
  const targets = files
    .map((f) => f.replace(/\\/g, '/'))
    .filter((f) => f.startsWith(`${APP}/`) && !f.endsWith('.spec.ts') && fsys.exists(f));

  for (const file of targets) {
    const source = fsys.read(file) ?? '';

    if (file.endsWith('.ts')) {
      const barrel = barrelDirOf(file);
      if (barrel && !fsys.exists(`${barrel}/index.ts`)) {
        violations.push({ file, rule: 'barril', message: `La carpeta '${barrel}' no tiene barril index.ts.` });
      }

      for (const specifier of importSpecifiers(source)) {
        const target = deepImportTarget(specifier);
        if (target && !file.startsWith(`${target}/`) && fsys.exists(`${target}/index.ts`)) {
          violations.push({
            file,
            rule: 'import-profundo',
            message: `Importa '${specifier}' saltándose el barril. Usa '@app/${target.slice(APP.length + 1)}'.`,
          });
        }
      }

      if (isPresentational(file)) {
        const forbidden = importSpecifiers(source).filter((s) => s.startsWith('@app/core/services') || s === '@angular/common/http');
        if (forbidden.length > 0) {
          violations.push({
            file,
            rule: 'presentacional-con-datos',
            message: `Componente presentacional que importa acceso a datos (${forbidden.join(', ')}). Recibe datos con input().`,
          });
        }
      }
    }

    const templates = file.endsWith('.html') ? [source] : file.endsWith('.ts') ? inlineTemplates(source) : [];
    for (const template of templates) {
      const depth = maxNestedDivs(template);
      if (depth > MAX_NESTED_DIVS) {
        violations.push({
          file,
          rule: 'divitis',
          message: `${depth} <div> anidados seguidos (máximo ${MAX_NESTED_DIVS}). Usa etiquetas semánticas.`,
        });
      }
    }
  }
  return violations;
}

function collectFiles(): string[] {
  const args = parseArgs(process.argv.slice(2));
  if (args.positional.length > 0) return args.positional;
  const since = flag(args, 'since');
  if (since) return changedFilesSince(since).filter((f) => f.status !== 'D').map((f) => f.path);
  return git(['diff', '--cached', '--name-only', '--diff-filter=ACMR']).stdout.split('\n').map((l) => l.trim()).filter(Boolean);
}

function main() {
  const files = collectFiles();
  const violations = checkFrontendInvariants(files, {
    exists: (rel) => fs.existsSync(path.resolve(rel)),
    read: (rel) => (fs.existsSync(rel) ? fs.readFileSync(rel, 'utf8') : null),
  });
  if (violations.length > 0) {
    console.error(`[verify:frontend-invariants] ${violations.length} violación(es):`);
    for (const v of violations) console.error(`  - [${v.rule}] ${v.file}: ${v.message}`);
    process.exit(1);
  }
  console.log(`OK: invariantes del frontend verificadas (${files.filter((f) => f.startsWith(`${APP}/`)).length} archivo(s) del frontend).`);
}

if (import.meta.main) {
  main();
}
