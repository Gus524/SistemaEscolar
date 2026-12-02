import { expect, test, describe } from 'bun:test';
import { parseAndGetNextTask, detectCycle } from '../next-task';

describe('next-task script parser & DAG validator', () => {
  test('returns the first executable task when no explicit dependencies are declared', () => {
    const content = `
# Domain Tasks
- [ ] [TASK-001] [AGENT: backend-agent] First task
- [ ] [TASK-002] [AGENT: backend-agent] Second task
    `.trim();

    const result = parseAndGetNextTask(content);
    expect(result.status).toBe('SUCCESS');
    expect(result.error).toBeUndefined();
    expect(result.task?.id).toBe('TASK-001');
  });

  test('respects linear order when previous task is completed', () => {
    const content = `
# Domain Tasks
- [x] [TASK-001] [AGENT: backend-agent] First task
- [ ] [TASK-002] [AGENT: backend-agent] Second task
    `.trim();

    const result = parseAndGetNextTask(content);
    expect(result.status).toBe('SUCCESS');
    expect(result.error).toBeUndefined();
    expect(result.task?.id).toBe('TASK-002');
  });

  test('resolves DAG dependencies declared via [DEPENDS: ...]', () => {
    const content = `
# Domain Tasks
- [x] [TASK-001] [AGENT: backend-agent] Task 1 completed
- [ ] [TASK-002] [AGENT: backend-agent] [DEPENDS: TASK-003] Task 2 depends on 3
- [x] [TASK-003] [AGENT: backend-agent] Task 3 completed
    `.trim();

    const result = parseAndGetNextTask(content);
    expect(result.status).toBe('SUCCESS');
    expect(result.task?.id).toBe('TASK-002');
  });

  test('detects circular dependencies (DFS Cycle Detection)', () => {
    const content = `
# Domain Tasks
- [ ] [TASK-001] [AGENT: backend-agent] [DEPENDS: TASK-002] Cycle A
- [ ] [TASK-002] [AGENT: backend-agent] [DEPENDS: TASK-001] Cycle B
    `.trim();

    const result = parseAndGetNextTask(content);
    expect(result.status).toBe('SUCCESS');
    expect(result.error).toContain('ERROR: CIRCULAR_DEPENDENCY_DETECTED');
    expect(result.error).toContain('TASK-001');
    expect(result.error).toContain('TASK-002');
  });

  test('detects malformed task entries', () => {
    const content = `
# Domain Tasks
- [ ] TASK-001 Malformed entry without brackets around TASK-ID
    `.trim();

    const result = parseAndGetNextTask(content);
    expect(result.status).toBe('SUCCESS');
    expect(result.error).toContain('ERROR: Malformed task entry');
  });

  test('returns ALL_COMPLETED when all tasks are checked', () => {
    const content = `
# Domain Tasks
- [x] [TASK-001] [AGENT: backend-agent] Task 1
- [X] [TASK-002] [AGENT: backend-agent] Task 2
    `.trim();

    const result = parseAndGetNextTask(content);
    expect(result.status).toBe('ALL_COMPLETED');
    expect(result.task).toBeUndefined();
  });
});
