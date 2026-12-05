import { describe, expect, it, beforeEach, afterEach } from 'bun:test';
import fs from 'node:fs';
import path from 'node:path';
import { escapeRegExp, searchAdrsCore } from '../search-adr.ts';

describe('search-adr unit & edge-case test suite', () => {
  const tempTestDir = path.resolve(process.cwd(), '.tmp-test-adrs');

  beforeEach(() => {
    if (fs.existsSync(tempTestDir)) {
      fs.rmSync(tempTestDir, { recursive: true, force: true });
    }
    fs.mkdirSync(tempTestDir, { recursive: true });
  });

  afterEach(() => {
    if (fs.existsSync(tempTestDir)) {
      fs.rmSync(tempTestDir, { recursive: true, force: true });
    }
  });

  it('escapeRegExp correctly sanitizes regex special characters (C++, O(n^2), IMapper<T>, wildcard *)', () => {
    expect(escapeRegExp('C++')).toBe('C\\+\\+');
    expect(escapeRegExp('O(n^2)')).toBe('O\\(n\\^2\\)');
    expect(escapeRegExp('IMapper<TDomain, TPersistence>')).toBe('IMapper<TDomain, TPersistence>');
    expect(escapeRegExp('* wildcard ?')).toBe('\\* wildcard \\?');
    expect(escapeRegExp('[TASK-001]')).toBe('\\[TASK-001\\]');
  });

  it('searches across multiple matching files without false negatives caused by RegExp lastIndex statefulness', () => {
    // File 1
    fs.writeFileSync(
      path.join(tempTestDir, 'ADR-001-singleton.md'),
      `# ADR-001: Singleton Override for Legacy SDK
- **Date:** 2026-08-20
- **Status:** APPROVED_UNDER_DEVELOPER_OVERRIDE

## Context
Overriding DI registration to use Singleton instance.
`
    );

    // File 2 (Must also match 'Singleton' without being skipped due to lastIndex state mutation)
    fs.writeFileSync(
      path.join(tempTestDir, 'ADR-002-cache-singleton.md'),
      `# ADR-002: Cache Singleton Allocation
- **Date:** 2026-08-20
- **Status:** APPROVED_UNDER_DEVELOPER_OVERRIDE

## Context
Allocating global Singleton in-memory cache.
`
    );

    const result = searchAdrsCore('Singleton', tempTestDir);
    expect(result.status).toBe('SUCCESS');
    expect(result.matches.length).toBe(2);
    expect(result.matches[0]).toContain('ADR-001: Singleton Override for Legacy SDK');
    expect(result.matches[0]).toContain('file://');
    expect(result.matches[1]).toContain('ADR-002: Cache Singleton Allocation');
    expect(result.matches[1]).toContain('file://');
  });

  it('handles search queries containing regex special symbols like O(n^2) safely', () => {
    fs.writeFileSync(
      path.join(tempTestDir, 'ADR-003-complexity.md'),
      `# ADR-003: Complexity Trade-Off
- **Date:** 2026-08-20

## Technical Justification
Accepting O(n^2) time complexity because dataset N is invariant and strictly < 100.
`
    );

    const result = searchAdrsCore('O(n^2)', tempTestDir);
    expect(result.status).toBe('SUCCESS');
    expect(result.matches.length).toBe(1);
    expect(result.matches[0]).toContain('ADR-003: Complexity Trade-Off');
  });

  it('ignores non-ADR files like README.md and .gitkeep', () => {
    fs.writeFileSync(path.join(tempTestDir, 'README.md'), '# Index of ADRs');
    fs.writeFileSync(path.join(tempTestDir, '.gitkeep'), '');
    fs.writeFileSync(
      path.join(tempTestDir, 'ADR-004-target.md'),
      `# ADR-004: Target ADR
- **Date:** 2026-08-20

## Context
Special query match.
`
    );

    const result = searchAdrsCore('Index', tempTestDir);
    expect(result.matches.length).toBe(0); // README.md should be ignored
  });

  it('returns NO_MATCH when keyword is not present in any ADR', () => {
    fs.writeFileSync(
      path.join(tempTestDir, 'ADR-005-other.md'),
      `# ADR-005: Unrelated Title
- **Date:** 2026-08-20

## Context
Normal clean architecture without overrides.
`
    );

    const result = searchAdrsCore('NonExistentKeyword12345', tempTestDir);
    expect(result.status).toBe('NO_MATCH');
    expect(result.matches.length).toBe(0);
  });
});
