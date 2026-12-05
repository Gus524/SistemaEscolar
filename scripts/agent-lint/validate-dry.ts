import fs from 'node:fs';
import path from 'node:path';
import { parseYamlFrontmatter, LintError } from './validate-formats';

export interface DryOverlapWarning extends LintError {
  overlappingSnippet: string;
  sourceFile: string;
}

export function detectRuleDuplication(filePath: string, content: string): LintError[] {
  const errors: LintError[] = [];

  // Check 1: Verbatim Claim-Check schema duplication in subagent prompts
  if (filePath.includes('/agents/') && !filePath.includes('global-architect-orchestrator')) {
    if (content.includes('===CLAIM_CHECK_START===') && content.includes('status: "SUCCESS" | "FAILURE"')) {
      const { frontmatter } = parseYamlFrontmatter(content);
      const knowledgeList = (frontmatter?.knowledge as string[]) || [];

      const hasKnowledgeRef = knowledgeList.some((k) =>
        k.includes('subagent-claim-check-protocol.md')
      );

      if (!hasKnowledgeRef || content.includes('artifact_type: "discovery" | "scout"')) {
        errors.push({
          file: filePath,
          rule: 'dry-claim-check-duplication',
          message:
            'Agent prompt duplicates verbatim Claim-Check payload schema. Declare knowledge: [ /.agents/rules/subagent-claim-check-protocol.md ] and reference the rule instead of duplicating M2M text.'
        });
      }
    }
  }

  // Check 2: Verbatim SDD State Machine table duplication
  if (filePath.includes('/agents/') && content.includes('| State | Trigger / Input | Action & Subagent |')) {
    errors.push({
      file: filePath,
      rule: 'dry-state-machine-duplication',
      message:
        'Agent prompt duplicates verbatim SDD State Machine comparison table. Declare knowledge: [ /.agents/rules/global-orchestration.md ] and reference the rule JIT instead.'
    });
  }

  return errors;
}

export function tokenizeText(text: string): string[] {
  return text
    .replace(/^---\r?\n([\s\S]*?)\r?\n---/g, '') // ignore YAML frontmatter
    .replace(/```[\s\S]*?```/g, '') // ignore code block internals
    .replace(/`[^`\n]*`/g, ' ') // ignore inline code (paths and commands are references, not prose)
    .replace(/^#+.*$/gm, '') // ignore markdown headers
    // Ignore standard protocol boilerplate lines
    .replace(/emit the canonical claim check payload conforming strictly to.*/gi, '')
    .replace(/read the assigned task chunk file.*/gi, '')
    .replace(/this registry records rejected antipatterns.*/gi, '')
    .toLowerCase()
    .replace(/[^a-z0-9áéíóúñ\s]/gi, ' ')
    .split(/\s+/)
    .filter((w) => w.length > 2);
}

export function generateNGrams(tokens: string[], n: number = 6): Map<string, number> {
  const nGrams = new Map<string, number>();
  for (let i = 0; i <= tokens.length - n; i++) {
    const gram = tokens.slice(i, i + n).join(' ');
    nGrams.set(gram, i);
  }
  return nGrams;
}

export function detectNGramDuplicates(
  filesMap: Map<string, string>,
  ngramSize: number = 6
): DryOverlapWarning[] {
  const warnings: DryOverlapWarning[] = [];
  const entries = Array.from(filesMap.entries());

  for (let i = 0; i < entries.length; i++) {
    for (let j = i + 1; j < entries.length; j++) {
      const [fileA, contentA] = entries[i];
      const [fileB, contentB] = entries[j];

      // Skip comparing rules against rules, memory against memory, or skills against themselves
      if (fileA.includes('/rules/') && fileB.includes('/rules/')) continue;
      if (fileA.includes('/memory/') && fileB.includes('/memory/')) continue;
      if (fileA.includes('/skills/') && fileB.includes('/skills/')) continue;
      if (fileA === fileB) continue;

      const tokensA = tokenizeText(contentA);
      const tokensB = tokenizeText(contentB);

      const ngramsA = generateNGrams(tokensA, ngramSize);
      const ngramsB = generateNGrams(tokensB, ngramSize);

      let sharedCount = 0;
      let sampleOverlap = '';

      for (const [gram] of ngramsA) {
        if (ngramsB.has(gram)) {
          sharedCount++;
          if (!sampleOverlap) sampleOverlap = gram;
        }
      }

      // Flag significant prose duplication (5+ overlapping 6-word blocks)
      if (sharedCount >= 5) {
        warnings.push({
          file: fileA,
          sourceFile: fileB,
          rule: 'dry-ngram-duplicate-block',
          message: `Detected ${sharedCount} duplicate 6-word blocks with '${fileB}'. Sample overlap: "${sampleOverlap}". Refactor into a shared rule or knowledge reference.`,
          overlappingSnippet: sampleOverlap
        });
      }
    }
  }

  return warnings;
}

export function runDryValidator(rootDir: string = process.cwd()): LintError[] {
  const errors: LintError[] = [];
  const filesMap = new Map<string, string>();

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

        filesMap.set(relPath, content);
        errors.push(...detectRuleDuplication(relPath, content));
      }
    }
  }

  scanDir(path.join(rootDir, '.agents'));
  scanDir(path.join(rootDir, 'backend', '.agents'));
  scanDir(path.join(rootDir, 'frontend', '.agents'));

  const ngramWarnings = detectNGramDuplicates(filesMap);
  errors.push(...ngramWarnings);

  return errors;
}
