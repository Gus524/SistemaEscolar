import fs from 'node:fs';
import path from 'node:path';
import { readActiveSpec } from './spec-init';

function parseArgs() {
  const args = process.argv.slice(2);
  const parsed: Record<string, string> = {};
  const positional: string[] = [];

  for (let i = 0; i < args.length; i++) {
    const arg = args[i];
    if (arg.startsWith('--')) {
      const parts = arg.substring(2).split('=');
      const key = parts[0];
      const val = parts.length > 1 ? parts.slice(1).join('=') : args[++i];
      parsed[key] = val;
    } else {
      positional.push(arg);
    }
  }

  return { parsed, positional };
}

function main() {
  const { parsed, positional } = parseArgs();

  // Legacy mode: bun run scripts/sdd/mark-task.ts <tasks_file_path> <task_id> <commit_hash>
  if (positional.length >= 3) {
    const [filePath, taskId, commitHash] = positional;
    markSingleTask(filePath, taskId, commitHash);
    return;
  }

  // Auto-resolve master if active_spec exists
  let masterPath = parsed['master'];
  if (!masterPath) {
    const activeSpec = readActiveSpec();
    if (activeSpec) masterPath = activeSpec.tasks_file;
  }

  // Chunk mode: bun run scripts/sdd/mark-task.ts --master=<path> --chunk=<path> --commit=<hash>
  if (masterPath && parsed['chunk'] && parsed['commit']) {
    markChunkTasks(masterPath, parsed['chunk'], parsed['commit']);
    return;
  }

  console.error('Usage:');
  console.error('  Legacy: bun scripts/mark-task.ts <tasks_file_path> <task_id> <commit_hash>');
  console.error('  Chunk:  bun scripts/mark-task.ts [--master=<tasks_file_path>] --chunk=<chunk_file_path> --commit=<commit_hash>');
  process.exit(1);
}

function markSingleTask(filePath: string, taskId: string, commitHash: string) {
  const absolutePath = path.resolve(process.cwd(), filePath);
  if (!fs.existsSync(absolutePath)) {
    console.error(`ERROR: Tasks file does not exist: ${filePath}`);
    process.exit(1);
  }

  const content = fs.readFileSync(absolutePath, 'utf8');
  const lines = content.split('\n');
  const taskRegex = /^(\s*-\s*\[([ xX])\]\s*\[(TASK-\d+|[A-Za-z0-9_-]+)\])(.*)$/;

  let targetLineIndex = -1;
  let alreadyCompleted = false;

  lines.forEach((line, index) => {
    const match = line.match(taskRegex);
    if (match && match[3].toLowerCase() === taskId.toLowerCase()) {
      targetLineIndex = index;
      alreadyCompleted = match[2].toLowerCase() === 'x';
    }
  });

  if (targetLineIndex === -1) {
    console.error(`ERROR: Task ID '${taskId}' not found in ${filePath}`);
    process.exit(1);
  }

  if (alreadyCompleted) {
    console.log(`OK: Task '${taskId}' is already marked completed.`);
    return;
  }

  lines[targetLineIndex] = lines[targetLineIndex].replace(/-\s*\[\s*\]/, `- [x]`) + ` (commit: ${commitHash})`;
  fs.writeFileSync(absolutePath, lines.join('\n'), 'utf8');
  console.log(`OK: Successfully marked '${taskId}' as completed with commit ${commitHash}`);
}

function markChunkTasks(masterPath: string, chunkPath: string, commitHash: string) {
  const absMaster = path.resolve(process.cwd(), masterPath);
  const absChunk = path.resolve(process.cwd(), chunkPath);

  if (!fs.existsSync(absMaster)) {
    console.error(`ERROR: Master tasks file does not exist: ${masterPath}`);
    process.exit(1);
  }
  if (!fs.existsSync(absChunk)) {
    console.error(`ERROR: Chunk file does not exist: ${chunkPath}`);
    process.exit(1);
  }

  const chunkContent = fs.readFileSync(absChunk, 'utf8');
  const taskRegex = /^\s*-\s*\[([ xX])\]\s*\[(TASK-\d+|[A-Za-z0-9_-]+)\]/gm;
  
  const chunkTasks: string[] = [];
  let match;
  while ((match = taskRegex.exec(chunkContent)) !== null) {
    chunkTasks.push(match[2]);
  }

  if (chunkTasks.length === 0) {
    console.log(`OK: No tasks found in chunk file ${chunkPath}`);
    return;
  }

  const masterLines = fs.readFileSync(absMaster, 'utf8').split('\n');
  const lineRegex = /^(\s*-\s*\[([ xX])\]\s*\[(TASK-\d+|[A-Za-z0-9_-]+)\])(.*)$/;

  let markedCount = 0;
  masterLines.forEach((line, index) => {
    const m = line.match(lineRegex);
    if (m) {
      const taskId = m[3];
      if (chunkTasks.some(t => t.toLowerCase() === taskId.toLowerCase())) {
        if (m[2].toLowerCase() !== 'x') {
          masterLines[index] = line.replace(/-\s*\[\s*\]/, `- [x]`) + ` (commit: ${commitHash})`;
          markedCount++;
        }
      }
    }
  });

  fs.writeFileSync(absMaster, masterLines.join('\n'), 'utf8');
  console.log(`OK: Successfully marked ${markedCount} tasks from chunk as completed with commit ${commitHash}`);
}

main();
