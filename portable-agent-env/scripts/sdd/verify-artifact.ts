import fs from 'node:fs';
import path from 'node:path';
import { readActiveSpec } from './spec-init';

export interface ValidationResult {
  valid: boolean;
  error?: string;
}

export function validateArtifactContent(
  content: string,
  artifactType: string,
  artifactPath: string = 'artifact.md'
): ValidationResult {
  if (!content || content.trim().length === 0) {
    return { valid: false, error: `ERROR: Artifact file is empty (0 bytes): ${artifactPath}` };
  }

  switch (artifactType.toLowerCase()) {
    case 'discovery': {
      const lines = content.split('\n');
      if (lines.length > 100) {
        return {
          valid: false,
          error: `ERROR: Discovery artifact '${artifactPath}' exceeds maximum line limit of 100 lines (Actual: ${lines.length} lines).`,
        };
      }
      const mandatorySections = [
        '## 1. Reusable Abstractions',
        '## 2. Execution Flow',
        '## 3. Key Files',
        '## 4. Lazy-Loading Index',
      ];
      const missing = mandatorySections.filter((s) => !content.includes(s));
      if (missing.length > 0) {
        return {
          valid: false,
          error: `ERROR: Discovery artifact '${artifactPath}' missing mandatory headers: ${missing.join(', ')}`,
        };
      }
      break;
    }
    case 'scout': {
      const mandatoryMetrics = [
        'files_to_touch',
        'layers_affected',
        'bounded_contexts',
        'schema_breaking_changes',
        'estimated_loc_delta',
      ];
      const missing = mandatoryMetrics.filter(
        (m) => !new RegExp(`${m}:\\s*\\d+`).test(content)
      );
      if (missing.length > 0) {
        return {
          valid: false,
          error: `ERROR: Scout artifact '${artifactPath}' missing or invalid mandatory metrics fields: ${missing.join(', ')}`,
        };
      }
      break;
    }
    case 'tasks': {
      const taskLines = content
        .split('\n')
        .filter((l) => /^\s*-\s*\[[ xX]\]/.test(l));

      if (taskLines.length === 0) {
        return {
          valid: false,
          error: `ERROR: Task artifact '${artifactPath}' contains no task items (- [ ]).`,
        };
      }

      for (const line of taskLines) {
        const hasTaskId = /\[(TASK-\d+|[A-Za-z0-9_-]+)\]/.test(line);
        const hasAgent = /\[AGENT:\s*[A-Za-z0-9_-]+\]/.test(line);
        if (!hasTaskId || !hasAgent) {
          return {
            valid: false,
            error: `ERROR: Task line in '${artifactPath}' violates mandatory format [TASK-XXX] [AGENT: name]: "${line.trim()}"`,
          };
        }
      }
      break;
    }
    case 'design': {
      const cleanContent = content.replace(/\s+/g, '');
      if (cleanContent.length < 150) {
        return {
          valid: false,
          error: `ERROR: Design artifact '${artifactPath}' too short (< 150 non-whitespace bytes).`,
        };
      }
      if (!/^##\s+[A-Za-z0-9_-]+/m.test(content)) {
        return {
          valid: false,
          error: `ERROR: Design artifact '${artifactPath}' missing mandatory Section Header (## SectionName).`,
        };
      }
      if (!/domain_impact:/i.test(content)) {
        return {
          valid: false,
          error: `ERROR: Design artifact '${artifactPath}' missing mandatory 'domain_impact:' block.`,
        };
      }
      break;
    }
    case 'qa': {
      if (content.length < 50) {
        return { valid: false, error: `ERROR: QA artifact '${artifactPath}' too short (< 50 bytes).` };
      }
      if (
        !/status:\s*"?(SUCCESS|FAILURE|PASSED|FAILED)"?/i.test(content) &&
        !/##\s*(Result|Execution|Summary|Report)/i.test(content)
      ) {
        return {
          valid: false,
          error: `ERROR: QA artifact '${artifactPath}' missing status or result section header.`,
        };
      }
      break;
    }
    case 'adr': {
      if (content.length < 80) {
        return { valid: false, error: `ERROR: ADR artifact '${artifactPath}' too short (< 80 bytes).` };
      }
      const mandatorySections = [
        '# ADR-',
        '## Context',
        '## Technical Justification',
        '## Accepted Technical Debt',
      ];
      const missing = mandatorySections.filter((s) => !content.includes(s));
      if (missing.length > 0) {
        return {
          valid: false,
          error: `ERROR: ADR artifact '${artifactPath}' missing mandatory headers: ${missing.join(', ')}`,
        };
      }
      break;
    }
    case 'manifest':
    case 'manifest-files': {
      const lines = content
        .split('\n')
        .map((l) => l.trim())
        .filter((l) => l.length > 0 && !l.startsWith('#'));
      if (lines.length === 0) {
        return {
          valid: false,
          error: `ERROR: Manifest artifact '${artifactPath}' contains no valid file paths.`,
        };
      }
      for (const filePath of lines) {
        const absPath = path.isAbsolute(filePath)
          ? filePath
          : path.resolve(process.cwd(), filePath);
        if (!fs.existsSync(absPath)) {
          return {
            valid: false,
            error: `ERROR: Manifest artifact '${artifactPath}' references non-existent file: '${filePath}'`,
          };
        }
      }
      break;
    }
    default:
      break;
  }

  return { valid: true };
}

function main() {
  const args = process.argv.slice(2);
  if (args.length < 1) {
    console.error('Usage: bun scripts/verify-artifact.ts <artifact_path|artifact_type> [artifact_type]');
    process.exit(1);
  }

  let artifactPath = args[0];
  let artifactType = args[1] || args[0];

  const activeSpec = readActiveSpec();

  // Handle single-argument or type alias resolution via active_spec.json
  if (activeSpec) {
    const aliasLower = artifactPath.toLowerCase();
    if (aliasLower === 'design') {
      artifactPath = activeSpec.design_file;
      artifactType = 'design';
    } else if (aliasLower === 'tasks') {
      artifactPath = activeSpec.tasks_file;
      artifactType = 'tasks';
    } else if (aliasLower === 'qa') {
      artifactPath = activeSpec.qa_report;
      artifactType = 'qa';
    }
  }

  if (artifactPath.trim().toUpperCase() === 'N/A' || artifactPath.trim().toLowerCase() === 'none') {
    console.log(`OK: Artifact path is N/A (Bypassing disk I/O validation)`);
    process.exit(0);
  }

  const absolutePath = path.isAbsolute(artifactPath)
    ? artifactPath
    : path.resolve(process.cwd(), artifactPath);

  if (!fs.existsSync(absolutePath)) {
    console.error(`ERROR: Artifact file does not exist: ${artifactPath}`);
    process.exit(1);
  }

  const stats = fs.statSync(absolutePath);
  if (stats.size === 0) {
    console.error(`ERROR: Artifact file is empty (0 bytes): ${artifactPath}`);
    process.exit(1);
  }

  const content = fs.readFileSync(absolutePath, 'utf8');
  const result = validateArtifactContent(content, artifactType, artifactPath);

  if (!result.valid) {
    console.error(result.error);
    process.exit(1);
  }

  console.log(`OK: Artifact valid (${artifactPath}, ${stats.size} bytes)`);
  process.exit(0);
}

if (import.meta.main) {
  main();
}
