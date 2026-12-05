import fs from 'node:fs';
import path from 'node:path';
import { assertPhase, readActiveSpec } from './spec-init';

function estimateLocBackend(taskDesc: string): number {
  const desc = taskDesc.toLowerCase();
  if (/\b(aggregate root|domain entity|service)\b/.test(desc)) return 250;
  if (/\b(repository|adapter|handler|controller)\b/.test(desc)) return 160;
  if (/\b(value object|domain event|dto|enum)\b/.test(desc)) return 80;
  return 30;
}

function estimateLocFrontend(taskDesc: string): number {
  const desc = taskDesc.toLowerCase();
  if (/\b(smart component|container|feature|signal store|state)\b/.test(desc)) return 250;
  if (/\b(dumb component|presentational|ui|ui adapter|apiservice)\b/.test(desc)) return 160;
  if (/\b(dto|interface|mapper|model)\b/.test(desc)) return 80;
  return 30;
}

function estimateLoc(taskDesc: string, scope: string): number {
  return scope === 'frontend' ? estimateLocFrontend(taskDesc) : estimateLocBackend(taskDesc);
}

function extractTargetBc(dir: string): string | null {
  const candidatePaths = [
    path.join(dir, 'backend-design.md'),
    path.join(dir, 'design.md'),
    path.join(dir, 'frontend-design.md')
  ];
  for (const p of candidatePaths) {
    if (fs.existsSync(p)) {
      const content = fs.readFileSync(p, 'utf8');
      const match = content.match(/target_bc:\s*["']?([^"'\r\n]+)["']?/i) ||
                    content.match(/Bounded Context:\s*["']?([^"'\r\n#]+)["']?/i) ||
                    content.match(/## Target Bounded Context\s*\n+([A-Za-z0-9_-]+)/i);
      if (match) return match[1].trim();
    }
  }
  return null;
}

function main() {
  // Enforce spec phase 5 for chunk-tasks execution
  const activeSpec = assertPhase(5, 'chunk-tasks');

  const args = process.argv.slice(2);
  let scopeArg = args.find(a => a.startsWith('--scope='))?.split('=')[1] || activeSpec.scope;
  let bcArg = args.find(a => a.startsWith('--bc='))?.split('=')[1] || activeSpec.bc;
  let fileArg = args.find(a => !a.startsWith('--')) || activeSpec.tasks_file;

  const absolutePath = path.isAbsolute(fileArg) ? fileArg : path.resolve(process.cwd(), fileArg);
  if (!fs.existsSync(absolutePath)) {
    console.error(`Error: Tasks file ${absolutePath} not found`);
    process.exit(1);
  }

  const specDir = path.resolve(process.cwd(), activeSpec.spec_dir);
  const targetBc = bcArg || extractTargetBc(specDir) || 'Shared';

  const lines = fs.readFileSync(absolutePath, 'utf-8').split('\n');
  const chunks: { agent: string, lines: string[] }[] = [];
  let currentChunkLines: string[] = [];
  let currentChunkLoc = 0;
  let currentAgent: string | null = null;
  const headerLines: string[] = [];

  const taskRegex = /^\s*-\s*\[([ xX])\]\s*\[(TASK-\d+|[A-Za-z0-9_-]+)\]\s*\[AGENT:\s*([^\]]+)\](.*)$/;
  const fallbackRegex = /^\s*-\s*\[([ xX])\]\s*\[(TASK-\d+|[A-Za-z0-9_-]+)\](.*)$/;

  for (const line of lines) {
    const match = line.match(taskRegex);
    const fallbackMatch = line.match(fallbackRegex);

    if (match || fallbackMatch) {
      const agent = match ? match[3].trim() : "general-coder";
      const desc = match ? match[4] : fallbackMatch![3];
      const loc = estimateLoc(desc, scopeArg);

      if (currentChunkLines.length > 0 && (agent !== currentAgent || currentChunkLoc + loc > 300)) {
        chunks.push({ agent: currentAgent!, lines: currentChunkLines });
        currentChunkLines = [];
        currentChunkLoc = 0;
      }

      currentAgent = agent;
      currentChunkLines.push(line);
      currentChunkLoc += loc;
    } else {
      if (chunks.length === 0 && currentChunkLines.length === 0) {
        headerLines.push(line);
      } else if (currentChunkLines.length > 0) {
        currentChunkLines.push(line);
      }
    }
  }

  if (currentChunkLines.length > 0) {
    chunks.push({ agent: currentAgent!, lines: currentChunkLines });
  }

  const chunksOutputDir = path.resolve(specDir, 'chunks');
  if (!fs.existsSync(chunksOutputDir)) {
    fs.mkdirSync(chunksOutputDir, { recursive: true });
  }

  const generatedFiles: string[] = [];
  chunks.forEach((chunk, index) => {
    const chunkId = `CHUNK-${(index + 1).toString().padStart(2, '0')}`;
    const agentClean = chunk.agent.replace(/[^a-zA-Z0-9-]/g, '').replace(/\s+/g, '-').toLowerCase();
    const chunkFile = path.join(chunksOutputDir, `chunk-${(index + 1).toString().padStart(2, '0')}-${agentClean}.md`);

    const metadataHeader = [
      '---',
      `chunk_id: "${chunkId}"`,
      `agent: "${chunk.agent}"`,
      `scope: "${scopeArg}"`,
      `bc: "${targetBc}"`,
      `mandatory_test_cmd: "bun run test:scoped --bc=${targetBc}"`,
      `mandatory_manifest_cmd: "bun run manifest:create --chunk=${chunkId} --files=\\"<files_list>\\""`,
      '---',
      '',
      `# TASK CHUNK SPECIFICATION: ${chunkId}`,
      `> **Mandatory Execution Directive:** You MUST execute 'bun run test:scoped --bc=${targetBc}' to verify your code. Do NOT run 'dotnet test' directly.`,
      `> **Mandatory Manifest Directive:** Upon completing code changes, execute 'bun run manifest:create --chunk=${chunkId} --files="file1,file2"'. Do NOT create files_manifest.txt manually.`,
      ''
    ];

    const fullContent = metadataHeader.concat(headerLines).concat(chunk.lines).join('\n');
    fs.writeFileSync(chunkFile, fullContent, 'utf8');
    generatedFiles.push(chunkFile);
  });

  console.log(`[OK] Task chunking complete. ${generatedFiles.length} chunks generated in specs/${activeSpec.slug}/chunks/ with BC: '${targetBc}'`);
  generatedFiles.forEach(file => console.log(file));
}

if (import.meta.main) {
  main();
}
