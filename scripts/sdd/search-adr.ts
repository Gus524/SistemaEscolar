import fs from 'node:fs';
import path from 'node:path';

// Utilidad para sanear inputs y prevenir Regex Injection
export function escapeRegExp(string: string): string {
  return string.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
}

export function searchAdrsCore(query: string, customDir?: string): { success: boolean; status: string; matches: string[] } {
  const adrDir = customDir || path.resolve(process.cwd(), '.agents/memory/adrs');

  if (!fs.existsSync(adrDir)) {
    return { success: true, status: 'NO_DATA', matches: [] };
  }

  const files = fs.readdirSync(adrDir).filter((f) => f.startsWith('ADR-') && f.endsWith('.md'));

  if (files.length === 0) {
    return { success: true, status: 'NO_DATA', matches: [] };
  }

  const results: string[] = [];
  const safeQuery = escapeRegExp(query);
  // Using 'i' instead of 'gi' to prevent stateful lastIndex mutation across files in loops
  const regex = new RegExp(safeQuery, 'i');

  for (const file of files) {
    const filePath = path.join(adrDir, file);
    const content = fs.readFileSync(filePath, 'utf8');

    if (regex.test(content)) {
      const titleMatch = content.match(/^#\s+(ADR-\d+:\s*.*)/m);
      const dateMatch = content.match(/-\s+\*\*(?:Date|Fecha):\*\*\s*(.*)/m);

      const title = titleMatch ? titleMatch[1].trim() : file;
      const date = dateMatch ? dateMatch[1].trim() : 'Unknown Date';

      results.push(`- [${title}](file://${filePath}) (Date: ${date})`);
    }
  }

  return {
    success: true,
    status: results.length > 0 ? 'SUCCESS' : 'NO_MATCH',
    matches: results,
  };
}

function main() {
  const query = process.argv.slice(2).join(' ').trim();
  if (!query) {
    console.error('[STATUS: FAILURE] Usage: bun run search:adr "<keyword>"');
    process.exit(1);
  }

  const result = searchAdrsCore(query);
  if (result.status === 'NO_DATA') {
    if (result.matches.length === 0) {
      console.log('[STATUS: NO_DATA] No ADR records have been created yet or directory does not exist.');
    }
    process.exit(0);
  }

  if (result.status === 'NO_MATCH') {
    console.log(`[STATUS: SUCCESS] No ADR matches found for query: "${query}"`);
    process.exit(0);
  }

  console.log(`[STATUS: SUCCESS] Architecture Decision Records matching "${query}":`);
  result.matches.forEach((r) => console.log(r));
  process.exit(0);
}

if (import.meta.main) {
  main();
}
