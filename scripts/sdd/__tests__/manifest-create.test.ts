import { describe, test, expect, beforeEach, afterEach } from 'bun:test';
import fs from 'node:fs';
import path from 'node:path';
import { execSync } from 'node:child_process';
import { getActiveSpecPath } from '../spec-init';

describe('manifest-create CLI script', () => {
  const testSlug = 'unit-test-manifest-spec';
  const activePath = getActiveSpecPath();

  beforeEach(() => {
    execSync(`bun run spec:init --slug=${testSlug} --scope=backend`, { encoding: 'utf8' });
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

  test('manifest:create should create chunk file manifest using active_spec.json artifacts_dir', () => {
    const output = execSync('bun run manifest:create --chunk=1 package.json .gitignore', { encoding: 'utf8' }).trim();
    expect(output).toBe(`specs/${testSlug}/manifests/manifest-1.txt`);

    const manifestAbsPath = path.resolve(process.cwd(), output);
    expect(fs.existsSync(manifestAbsPath)).toBeTrue();

    const content = fs.readFileSync(manifestAbsPath, 'utf8');
    expect(content).toContain('package.json');
    expect(content).toContain('.gitignore');
  });
});
