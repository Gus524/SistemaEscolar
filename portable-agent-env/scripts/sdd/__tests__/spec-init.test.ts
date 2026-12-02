import { describe, test, expect, beforeEach, afterEach } from 'bun:test';
import fs from 'node:fs';
import path from 'node:path';
import { execSync } from 'node:child_process';
import { readActiveSpec, getActiveSpecPath } from '../spec-init';

describe('spec-init & active_spec state lifecycle', () => {
  const testSlug = 'unit-test-active-spec';
  const activePath = getActiveSpecPath();

  beforeEach(() => {
    if (fs.existsSync(activePath)) {
      fs.rmSync(activePath, { force: true });
    }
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

  test('spec:init CLI should create .sdd/active_spec.json and spec directories', () => {
    const output = execSync(`bun run spec:init --slug=${testSlug} --scope=backend`, { encoding: 'utf8' });
    expect(output).toContain("OK: Spec initialized");

    const spec = readActiveSpec();
    expect(spec).not.toBeNull();
    expect(spec?.slug).toBe(testSlug);
    expect(spec?.scope).toBe('backend');
    expect(spec?.current_phase).toBe(1);
    expect(spec?.design_file).toBe(`specs/${testSlug}/backend-design.md`);

    const specDirExists = fs.existsSync(path.resolve(process.cwd(), 'specs', testSlug));
    expect(specDirExists).toBeTrue();
  });

  test('spec:status CLI should display active spec and update phase when --set-phase is passed', () => {
    execSync(`bun run spec:init --slug=${testSlug} --scope=backend`, { encoding: 'utf8' });

    const statusOutput = execSync('bun run spec:status', { encoding: 'utf8' });
    expect(statusOutput).toContain('[ACTIVE SPEC STATUS]');
    expect(statusOutput).toContain(testSlug);

    const updateOutput = execSync('bun run spec:status --set-phase=5', { encoding: 'utf8' });
    expect(updateOutput).toContain('Phase updated to 5');

    const updatedSpec = readActiveSpec();
    expect(updatedSpec?.current_phase).toBe(5);
    expect(updatedSpec?.phase_name).toBe('Chunks');
  });
});
