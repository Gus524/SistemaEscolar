import fs from 'node:fs';
import path from 'node:path';
import { flag, parseArgs } from './lib/common';
import { readTelemetry } from './lib/telemetry';
import { readActiveSpec, resolveStatePath } from './spec-init';

export type Entry = ReturnType<typeof readTelemetry>[number];

/** Rutas citadas entre comillas invertidas en context.md (las que seleccionó la pre-inferencia). */
export function contextFiles(contextMarkdown: string): Set<string> {
  return new Set([...contextMarkdown.matchAll(/`([^`\s]+\.(cs|ts|html|scss|json|csproj|md|sql))`/g)].map((m) => m[1]));
}

export function summarize(entries: Entry[], context: Set<string> | null) {
  const tools = entries.filter((e) => e.event === 'tool');
  const byAgent: Record<string, Record<string, number>> = {};
  for (const e of tools) {
    const agent = e.agent ?? 'main';
    byAgent[agent] ??= {};
    byAgent[agent][e.tool ?? '?'] = (byAgent[agent][e.tool ?? '?'] ?? 0) + 1;
  }
  const reads = [...new Set(tools.filter((e) => e.tool === 'Read' && e.target).map((e) => String(e.target)))].sort();
  const outside = context ? reads.filter((r) => !context.has(r) && !r.startsWith('.agents/') && !r.includes('/.agents/') && !r.startsWith('specs/')) : null;
  const blocked = entries.filter((e) => e.event === 'blocked');
  return { total: tools.length, byAgent, reads, outside, blocked };
}

export function renderSummary(slug: string, s: ReturnType<typeof summarize>): string {
  const lines = [`# Telemetría de ${slug}`, '', `- **Acciones registradas:** ${s.total}`, `- **Archivos leídos (distintos):** ${s.reads.length}`];
  if (s.outside) lines.push(`- **Lecturas de código fuera de context.md:** ${s.outside.length}${s.outside.length ? ` (${s.outside.join(', ')})` : ''}`);
  lines.push(`- **Acciones bloqueadas por los controles:** ${s.blocked.length}`, '', '## Acciones por agente', '', '| Agente | Herramientas |', '|---|---|');
  for (const [agent, tools] of Object.entries(s.byAgent)) {
    lines.push(`| ${agent} | ${Object.entries(tools).map(([t, n]) => `${t}: ${n}`).join(', ')} |`);
  }
  lines.push('', '## Bloqueos', '');
  if (s.blocked.length === 0) lines.push('_Ninguno._');
  for (const b of s.blocked) lines.push(`- \`${b.agent}\` → ${b.tool} \`${String(b.target).slice(0, 120)}\`: ${b.reason}`);
  return lines.join('\n') + '\n';
}

function main() {
  const args = parseArgs(process.argv.slice(2));
  const spec = readActiveSpec();
  const slug = flag(args, 'spec') ?? spec?.slug;
  if (!slug) {
    console.error('Uso: bun run odd:report [--spec=<slug>] [--write]  (sin spec activa, indica --spec)');
    process.exit(1);
  }
  const contextPath = spec?.slug === slug ? resolveStatePath(spec.context_file) : null;
  const context = contextPath && fs.existsSync(contextPath) ? contextFiles(fs.readFileSync(contextPath, 'utf8')) : null;
  const report = renderSummary(slug, summarize(readTelemetry().filter((e) => e.spec === slug), context));
  console.log(report);
  if (args.flags.write && spec?.slug === slug) {
    const out = path.join(resolveStatePath(spec.reports_dir), 'telemetry.md');
    fs.mkdirSync(path.dirname(out), { recursive: true });
    fs.writeFileSync(out, report, 'utf8');
    console.log(`[odd:report] Escrito en ${path.relative(process.cwd(), out)}`);
  }
}

if (import.meta.main) {
  main();
}
