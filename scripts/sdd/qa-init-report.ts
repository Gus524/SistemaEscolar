import fs from 'node:fs';
import path from 'node:path';
import { execSync } from 'node:child_process';
import { assertPhase, updateActiveSpec } from './spec-init';

function main() {
  const spec = assertPhase(6, 'qa-init-report');


  const scope = spec.scope || 'backend';
  const specDir = path.resolve(process.cwd(), spec.spec_dir);
  const reportsDir = path.resolve(specDir, 'reports');
  if (!fs.existsSync(reportsDir)) {
    fs.mkdirSync(reportsDir, { recursive: true });
  }

  const targetReportPath = path.join(reportsDir, 'qa-report.md');

  console.log(`Running QA Coverage for scope '${scope}'...`);
  let testSuccess = true;
  let testOutput = '';

  try {
    testOutput = execSync(`bun run qa:coverage --scope=${scope} --threshold=80`, {
      encoding: 'utf8',
      stdio: ['ignore', 'pipe', 'pipe']
    });
  } catch (err: any) {
    testSuccess = false;
    testOutput = (err.stdout || '') + '\n' + (err.stderr || '');
  }

  const coverageMatch = testOutput.match(/Coverage:\s*([\d.]+)%/i) || testOutput.match(/(\d+)%\s*coverage/i);
  const coverageStr = coverageMatch ? `${coverageMatch[1]}%` : 'N/A';

  const scaffoldContent = [
    `# QA Audit Report: ${spec.slug}`,
    `- **Date:** ${new Date().toISOString().split('T')[0]}`,
    `- **Scope:** ${scope}`,
    `- **Bounded Context:** ${spec.bc || 'Shared'}`,
    `- **Automated Suite Execution:** ${testSuccess ? 'PASSED (Exit Code 0)' : 'FAILED (Exit Code Non-Zero)'}`,
    `- **Calculated Coverage:** ${coverageStr} (Threshold: 80%)`,
    ``,
    `## 1. Code Quality & DDD Architecture Audit`,
    `<!-- QA_AGENT_INPUT_START: QUALITY -->`,
    `- [ ] **Ubiquitous Language Audit:** Domain entities and factory methods use Spanish identifiers ('Nuevo()', 'Siguiente()') and NO English identifiers ('New()', 'Create()'). [Select: PASSED | FAILED | N/A]`,
    `- [ ] **Aggregate Root Encapsulation Audit:** Mutating operations are encapsulated inside Aggregate Roots; 0 'foreach' mutation loops in Command Handlers. [Select: PASSED | FAILED | N/A]`,
    `- [ ] **CQRS Pattern Audit:** Read Queries execute via 'IQueryExecutor'; 0 direct 'IRepository' injections in Query Handlers. [Select: PASSED | FAILED | N/A]`,
    `- [ ] **Deep Modules & SRP Audit:** No shallow 1-line getter/setter wrapper methods created under false SRP interpretation. [Select: PASSED | FAILED | N/A]`,
    ``,
    `[PENDING_QA_AGENT_INPUT: Detailed qualitative code audit notes on Domain models, CQRS handlers, and layer boundaries]`,
    `<!-- QA_AGENT_INPUT_END: QUALITY -->`,
    ``,
    `## 2. Edge Cases & Invariants Verification`,
    `<!-- QA_AGENT_INPUT_START: EDGE_CASES -->`,
    `[PENDING_QA_AGENT_INPUT: Detailed audit of business invariants, nullability guards, and edge case test coverage]`,
    `<!-- QA_AGENT_INPUT_END: EDGE_CASES -->`,
    ``,
    `## 3. Approval Recommendation`,
    `<!-- QA_AGENT_INPUT_START: APPROVAL -->`,
    `status: "${testSuccess ? 'SUCCESS' : 'FAILURE'}"`,
    `summary: "[PENDING_QA_AGENT_INPUT: 1-sentence qualitative summary for Developer]"`,
    `<!-- QA_AGENT_INPUT_END: APPROVAL -->`,
    ``,
    `## Raw Runner Execution Log`,
    `\`\`\`text`,
    testOutput.trim().slice(-1500),
    `\`\`\``
  ].join('\n');

  fs.writeFileSync(targetReportPath, scaffoldContent, 'utf8');

  // Update active spec with QA report path and phase 6
  updateActiveSpec({
    current_phase: 6,
    qa_report: `specs/${spec.slug}/reports/qa-report.md`,
    reports_dir: `specs/${spec.slug}/reports`
  });

  console.log(`OK: Scaffolded QA Report created at: ${spec.qa_report}`);
  console.log(`State updated to Phase 6 (QA). Subagent instructions: Populate the [PENDING_QA_AGENT_INPUT] sections in '${spec.qa_report}'.`);
}

if (import.meta.main) {
  main();
}
