import fs from 'node:fs';
import path from 'node:path';
import { flag, parseArgs, PATHS, repoRoot } from './lib/common';
import { assertPhase, readActiveSpec, resolveStatePath } from './spec-init';

/**
 * Pre-inferencia determinista (Fase 0).
 *
 * Modo grafo:    bun run context:extract --target=<archivo|Tipo>[,<más>] [--budget=8000] [--scope=backend|frontend|fullstack] [--write]
 *   Construye un grafo de dependencias entre archivos (A usa un símbolo declarado en B), aplica PageRank
 *   personalizado desde las semillas y selecciona los archivos más relevantes hasta agotar el presupuesto.
 * Modo markdown: bun run context:extract <archivo.md> "<encabezado>"   → extrae una sección de un documento.
 */

export interface SourceFile {
  path: string;
  content: string;
}

export interface Graph {
  nodes: string[];
  /** Dependencias directas: archivo → archivos cuyos símbolos usa. */
  edges: Map<string, Set<string>>;
  symbols: Map<string, Set<string>>;
}

export interface RankedFile {
  path: string;
  rank: number;
  tokens: number;
  seed: boolean;
}

export const DAMPING = 0.85;
export const DEFAULT_BUDGET = 8000;
const EXCLUDED = /(\/bin\/|\/obj\/|\/Migrations\/|\/SistemaEscolar\.[A-Za-z]+Tests\/|\.spec\.ts$|\/node_modules\/|\/dist\/)/;

/** Estimación determinista de tokens (≈ 4 caracteres por token). */
export function estimateTokens(content: string): number {
  return Math.ceil(content.length / 4);
}

function stripComments(content: string): string {
  return content.replace(/\/\*[\s\S]*?\*\//g, '').replace(/\/\/[^\n]*/g, '');
}

/** Símbolos que declara un archivo (tipos en C#; exportaciones en TypeScript). */
export function declaredSymbols(file: SourceFile): string[] {
  const code = stripComments(file.content);
  const pattern = file.path.endsWith('.cs')
    ? /\b(?:class|record|interface|enum|struct)\s+([A-Z]\w*)/g
    : /\bexport\s+(?:default\s+)?(?:abstract\s+)?(?:class|interface|type|const|function|enum)\s+([A-Za-z_]\w*)/g;
  return [...new Set([...code.matchAll(pattern)].map((m) => m[1]))];
}

export function buildGraph(files: SourceFile[]): Graph {
  const symbols = new Map<string, Set<string>>();
  for (const file of files) {
    for (const symbol of declaredSymbols(file)) {
      if (!symbols.has(symbol)) symbols.set(symbol, new Set());
      symbols.get(symbol)!.add(file.path);
    }
  }
  const edges = new Map<string, Set<string>>();
  for (const file of files) {
    const deps = new Set<string>();
    const identifiers = new Set(stripComments(file.content).match(/\b[A-Za-z_]\w*\b/g) ?? []);
    for (const id of identifiers) {
      for (const target of symbols.get(id) ?? []) if (target !== file.path) deps.add(target);
    }
    edges.set(file.path, deps);
  }
  return { nodes: files.map((f) => f.path), edges, symbols };
}

/**
 * PageRank personalizado sobre el grafo no dirigido (dependencias y dependientes):
 * PR(v) = (1 - d)·p_v + d·Σ_{u ∈ M(v)} PR(u) / L(u), con p concentrado en las semillas.
 */
export function personalizedPageRank(graph: Graph, seeds: string[], damping = DAMPING, iterations = 100, tolerance = 1e-10): Map<string, number> {
  const neighbors = new Map<string, Set<string>>(graph.nodes.map((n) => [n, new Set<string>()]));
  for (const [from, deps] of graph.edges) {
    for (const to of deps) {
      neighbors.get(from)!.add(to);
      neighbors.get(to)!.add(from);
    }
  }
  const personalization = new Map(graph.nodes.map((n) => [n, seeds.includes(n) ? 1 / seeds.length : 0]));
  let rank = new Map(personalization);
  for (let i = 0; i < iterations; i++) {
    const next = new Map(graph.nodes.map((n) => [n, (1 - damping) * personalization.get(n)!]));
    let dangling = 0;
    for (const node of graph.nodes) {
      const out = neighbors.get(node)!;
      const share = rank.get(node)!;
      if (out.size === 0) dangling += share;
      else for (const to of out) next.set(to, next.get(to)! + (damping * share) / out.size);
    }
    for (const node of graph.nodes) next.set(node, next.get(node)! + damping * dangling * personalization.get(node)!);
    const delta = graph.nodes.reduce((sum, n) => sum + Math.abs(next.get(n)! - rank.get(n)!), 0);
    rank = next;
    if (delta < tolerance) break;
  }
  return rank;
}

/** Selecciona por PageRank descendente hasta agotar el presupuesto; las semillas van siempre primero. */
export function selectByBudget(files: SourceFile[], rank: Map<string, number>, seeds: string[], budget: number): RankedFile[] {
  const ranked = files
    .map((f) => ({ path: f.path, rank: rank.get(f.path) ?? 0, tokens: estimateTokens(f.content), seed: seeds.includes(f.path) }))
    .filter((f) => f.seed || f.rank > 0)
    .sort((a, b) => Number(b.seed) - Number(a.seed) || b.rank - a.rank || a.path.localeCompare(b.path));
  const selected: RankedFile[] = [];
  let used = 0;
  for (const file of ranked) {
    if (file.seed || used + file.tokens <= budget) {
      selected.push(file);
      used += file.tokens;
    }
  }
  return selected;
}

/** Resuelve cada semilla como ruta de archivo o como nombre de símbolo declarado. */
export function resolveSeeds(targets: string[], graph: Graph): { seeds: string[]; unresolved: string[] } {
  const seeds = new Set<string>();
  const unresolved: string[] = [];
  for (const raw of targets.map((t) => t.trim()).filter(Boolean)) {
    const normalized = raw.replace(/\\/g, '/').replace(/^\.\//, '');
    if (graph.nodes.includes(normalized)) seeds.add(normalized);
    else if (graph.symbols.has(raw)) graph.symbols.get(raw)!.forEach((f) => seeds.add(f));
    else unresolved.push(raw);
  }
  return { seeds: [...seeds], unresolved };
}

export function collectSources(scope: string, root: string = repoRoot()): SourceFile[] {
  const dirs: [string, RegExp][] = [];
  if (scope !== 'frontend') dirs.push([PATHS.backendDir, /\.cs$/]);
  if (scope !== 'backend') dirs.push([PATHS.frontendApp, /\.(ts|html)$/]);
  const files: SourceFile[] = [];
  for (const [dir, ext] of dirs) {
    const abs = path.join(root, dir);
    if (!fs.existsSync(abs)) continue;
    for (const rel of fs.readdirSync(abs, { recursive: true, encoding: 'utf8' })) {
      const filePath = `${dir}/${rel.replace(/\\/g, '/')}`;
      if (ext.test(filePath) && !EXCLUDED.test(filePath)) files.push({ path: filePath, content: fs.readFileSync(path.join(root, filePath), 'utf8') });
    }
  }
  return files;
}

export function renderContext(slug: string, seeds: string[], selected: RankedFile[], totalTokens: number, budget: number): string {
  const used = selected.reduce((s, f) => s + f.tokens, 0);
  const reduction = totalTokens > 0 ? (100 * (1 - used / totalTokens)).toFixed(1) : '0';
  return [
    `# Contexto podado: ${slug}`,
    '',
    `- **Semillas:** ${seeds.map((s) => `\`${s}\``).join(', ')}`,
    `- **Presupuesto:** ${budget} tokens · **Seleccionado:** ${selected.length} archivos, ${used} tokens de ${totalTokens} del alcance (−${reduction} %)`,
    `- **Método:** grafo de dependencias por símbolos + PageRank personalizado (d = ${DAMPING})`,
    '',
    '| # | Archivo | PageRank | Tokens |',
    '|---|---|---|---|',
    ...selected.map((f, i) => `| ${i + 1} | \`${f.path}\`${f.seed ? ' (semilla)' : ''} | ${f.rank.toFixed(4)} | ${f.tokens} |`),
    '',
    '## Instrucciones para los agentes',
    '',
    'Lee primero estos archivos, en este orden. Si necesitas abrir otro, justifícalo en tu reporte: la telemetría registra las lecturas fuera de esta lista.',
    '',
  ].join('\n');
}

function markdownSection(filePath: string, query: string) {
  const absolutePath = path.isAbsolute(filePath) ? filePath : path.resolve(process.cwd(), filePath);
  if (!fs.existsSync(absolutePath)) {
    console.error(`ERROR: File does not exist: ${filePath}`);
    process.exit(1);
  }
  const lines = fs.readFileSync(absolutePath, 'utf8').split('\n');
  const normalizedQuery = query.toLowerCase().replace(/#/g, '').trim();
  let inSection = false;
  const extracted: string[] = [];
  for (const line of lines) {
    if (line.startsWith('#')) {
      const header = line.replace(/#/g, '').trim().toLowerCase();
      if (header.includes(normalizedQuery)) inSection = true;
      else if (inSection) break;
    }
    if (inSection) extracted.push(line);
  }
  if (extracted.length === 0) {
    console.error(`ERROR: Section matching '${query}' not found in ${filePath}`);
    process.exit(1);
  }
  console.log(extracted.join('\n'));
}

function main() {
  const args = parseArgs(process.argv.slice(2));
  const target = flag(args, 'target');

  if (!target) {
    if (args.positional.length < 2) {
      console.error('Usage: bun run context:extract --target=<archivo|Tipo>[,...] [--budget=8000] [--write]  |  bun run context:extract <archivo.md> "<encabezado>"');
      process.exit(1);
    }
    markdownSection(args.positional[0], args.positional[1]);
    return;
  }

  const spec = args.flags.write ? assertPhase([0, 1], 'context:extract --write') : readActiveSpec();
  const scope = flag(args, 'scope') ?? spec?.scope ?? 'backend';
  const budget = Number(flag(args, 'budget') ?? DEFAULT_BUDGET);
  const files = collectSources(scope);
  const graph = buildGraph(files);
  const { seeds, unresolved } = resolveSeeds(target.split(','), graph);
  if (unresolved.length > 0 || seeds.length === 0) {
    console.error(`[context:extract] No se encontraron estas semillas en el alcance '${scope}': ${unresolved.join(', ') || target}`);
    process.exit(1);
  }

  const selected = selectByBudget(files, personalizedPageRank(graph, seeds), seeds, budget);
  const totalTokens = files.reduce((sum, f) => sum + estimateTokens(f.content), 0);
  const output = renderContext(spec?.slug ?? 'sin-spec', seeds, selected, totalTokens, budget);

  if (args.flags.write && spec) {
    const out = resolveStatePath(spec.context_file);
    fs.mkdirSync(path.dirname(out), { recursive: true });
    fs.writeFileSync(out, output, 'utf8');
    console.log(`[context:extract] ${selected.length} de ${files.length} archivos (${selected.reduce((s, f) => s + f.tokens, 0)}/${totalTokens} tokens) → ${spec.context_file}`);
  } else {
    console.log(output);
  }
}

if (import.meta.main) {
  main();
}
