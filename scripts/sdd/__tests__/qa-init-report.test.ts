import { describe, test, expect, beforeEach, afterEach } from 'bun:test';
import fs from 'node:fs';
import path from 'node:path';
import { execSync } from 'node:child_process';
import { readActiveSpec, getActiveSpecPath } from '../spec-init';

describe('qa-init-report CLI script', () => {
  const testSlug = 'unit-test-qa-spec';
  const activePath = getActiveSpecPath();

  beforeEach(() => {
    execSync(`bun run spec:init --slug=${testSlug} --scope=backend`, { encoding: 'utf8' });
    execSync(`bun run spec:status --set-phase=6`, { encoding: 'utf8' });
  });

  afterEach(() => {
    if (fs.existsSync(activePath)) {
      fs.rmSync(activePath, { force: true });
    }
    const specDir = path.resolve(process.cwd(), 'specs', testSlug);
    if (fs.existsSync(specDir)) {
      fs.rmSync(specDir, { recursive: true, force: true });
    }
  });

  test('qa:init-report should scaffold qa-report.md and advance phase to 6 (QA)', () => {
    const reportPath = path.resolve(process.cwd(), 'specs', testSlug, 'reports', 'qa-report.md');
    
    const output = execSync('bun run qa:init-report', { encoding: 'utf8' });
    expect(output).toContain('Scaffolded QA Report created');

    expect(fs.existsSync(reportPath)).toBeTrue();
    const content = fs.readFileSync(reportPath, 'utf8');
    expect(content).toContain(`QA Audit Report: ${testSlug}`);
    expect(content).toContain('[PENDING_QA_AGENT_INPUT');

    const updatedSpec = readActiveSpec();
    expect(updatedSpec?.current_phase).toBe(6);
    expect(updatedSpec?.phase_name).toBe('QA');
  }, 120000);
});
