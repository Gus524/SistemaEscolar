import fs from 'node:fs';
import path from 'node:path';
import { readActiveSpec } from './spec-init';

export interface TaskEntry {
  lineIndex: number;
  completed: boolean;
  id: string;
  dependsOn: string[];
  rawLine: string;
}

export interface ParseResult {
  status: 'SUCCESS' | 'NO_TASKS' | 'ALL_COMPLETED';
  task?: TaskEntry;
  rawLine?: string;
  error?: string;
}

export function detectCycle(tasks: TaskEntry[]): string[] | null {
  const taskMap = new Map<string, TaskEntry>();
  tasks.forEach((t) => taskMap.set(t.id.toLowerCase(), t));

  const state = new Map<string, number>(); // 0: unvisited, 1: visiting, 2: visited
  const stack: string[] = [];

  function dfs(nodeId: string): string[] | null {
    state.set(nodeId, 1);
    stack.push(nodeId);

    const task = taskMap.get(nodeId);
    if (task) {
      for (const depId of task.dependsOn) {
        const depLower = depId.toLowerCase();
        if (!taskMap.has(depLower)) continue;

        const depState = state.get(depLower) || 0;
        if (depState === 1) {
          const cycleStartIndex = stack.indexOf(depLower);
          const cyclePath = stack.slice(cycleStartIndex).concat(depLower);
          return cyclePath.map((id) => {
            const entry = taskMap.get(id);
            return entry ? entry.id : id;
          });
        }
        if (depState === 0) {
          const cycle = dfs(depLower);
          if (cycle) return cycle;
        }
      }
    }

    stack.pop();
    state.set(nodeId, 2);
    return null;
  }

  for (const task of tasks) {
    const idLower = task.id.toLowerCase();
    if ((state.get(idLower) || 0) === 0) {
      const cycle = dfs(idLower);
      if (cycle) return cycle;
    }
  }

  return null;
}

export function parseAndGetNextTask(content: string): ParseResult {
  const lines = content.split('\n');
  const taskRegex = /^(\s*-\s*\[([ xX])\]\s*\[(TASK-\d+|[A-Za-z0-9_-]+)\])(.*)$/;
  const candidateTaskRegex = /^\s*-\s*\[[ xX]?\]/;

  const taskEntries: TaskEntry[] = [];

  for (let index = 0; index < lines.length; index++) {
    const line = lines[index];
    const isCandidate = candidateTaskRegex.test(line);
    const match = line.match(taskRegex);

    if (isCandidate && !match) {
      return {
        status: 'SUCCESS',
        error: `ERROR: Malformed task entry at line ${index + 1}: "${line.trim()}". Task must follow format "- [ ] [TASK-ID] [AGENT: name] ..."`
      };
    }

    if (match) {
      const dependsMatch = line.match(/\[DEPENDS:\s*([A-Za-z0-9_,-]+)\]/i);
      const dependsOn = dependsMatch
        ? dependsMatch[1].split(/[\s,]+/).filter(Boolean)
        : [];

      taskEntries.push({
        lineIndex: index,
        completed: match[2].toLowerCase() === 'x',
        id: match[3],
        dependsOn,
        rawLine: line.trim(),
      });
    }
  }

  if (taskEntries.length === 0) {
    return { status: 'NO_TASKS' };
  }

  const cycle = detectCycle(taskEntries);
  if (cycle) {
    return {
      status: 'SUCCESS',
      error: `ERROR: CIRCULAR_DEPENDENCY_DETECTED: Cycle found [${cycle.join(' -> ')}]`
    };
  }

  const uncompleted = taskEntries.filter((t) => !t.completed);
  if (uncompleted.length === 0) {
    return { status: 'ALL_COMPLETED' };
  }

  const executableTask = uncompleted.find((task) => {
    if (task.dependsOn.length === 0) {
      const taskIndex = taskEntries.findIndex((t) => t.id === task.id);
      if (taskIndex > 0) {
        return taskEntries[taskIndex - 1].completed;
      }
      return true;
    }
    return task.dependsOn.every((depId) => {
      const depTask = taskEntries.find(
        (t) => t.id.toLowerCase() === depId.toLowerCase()
      );
      return depTask ? depTask.completed : false;
    });
  });

  if (!executableTask) {
    return {
      status: 'SUCCESS',
      error: 'ERROR: DAG Deadlock detected! Pending tasks exist but none have satisfied dependencies.'
    };
  }

  return {
    status: 'SUCCESS',
    task: executableTask,
    rawLine: executableTask.rawLine
  };
}

function main() {
  const args = process.argv.slice(2);
  let filePath = args[0];

  if (!filePath) {
    const activeSpec = readActiveSpec();
    if (activeSpec) {
      filePath = activeSpec.tasks_file;
    } else {
      console.error('Usage: bun scripts/next-task.ts <tasks_file_path>');
      process.exit(1);
    }
  }

  const absolutePath = path.isAbsolute(filePath)
    ? filePath
    : path.resolve(process.cwd(), filePath);

  if (!fs.existsSync(absolutePath)) {
    console.error(`ERROR: Tasks file does not exist: ${filePath}`);
    process.exit(1);
  }

  const content = fs.readFileSync(absolutePath, 'utf8');
  const result = parseAndGetNextTask(content);

  if (result.error) {
    console.error(result.error);
    process.exit(1);
  }

  if (result.status === 'NO_TASKS') {
    console.log('NO_TASKS');
    process.exit(0);
  }

  if (result.status === 'ALL_COMPLETED') {
    console.log('ALL_COMPLETED');
    process.exit(0);
  }

  if (result.rawLine) {
    console.log(result.rawLine);
    process.exit(0);
  }
}

if (import.meta.main) {
  main();
}
