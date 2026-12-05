import { expect, test, describe, beforeAll, afterAll } from "bun:test";
import { spawnSync } from "bun";
import fs from "node:fs";
import path from "node:path";

describe("mark-task CLI (Chunk Mode)", () => {
  const scriptPath = "scripts/sdd/mark-task.ts";
  const tempMasterPath = path.resolve(__dirname, "temp-master.md");
  const tempChunkPath = path.resolve(__dirname, "temp-chunk.md");

  beforeAll(() => {
    fs.writeFileSync(tempMasterPath, "- [ ] [TASK-001] Do A\n- [ ] [TASK-002] Do B\n- [ ] [TASK-003] Do C\n", "utf8");
    fs.writeFileSync(tempChunkPath, "- [ ] [TASK-001] Do A\n- [ ] [TASK-002] Do B\n", "utf8");
  });

  afterAll(() => {
    if (fs.existsSync(tempMasterPath)) fs.unlinkSync(tempMasterPath);
    if (fs.existsSync(tempChunkPath)) fs.unlinkSync(tempChunkPath);
  });

  test("should mark all tasks from chunk in master file", () => {
    const { stdout, exitCode } = spawnSync(["bun", "run", scriptPath, `--master=${tempMasterPath}`, `--chunk=${tempChunkPath}`, `--commit=123abc4`]);
    expect(exitCode).toBe(0);
    expect(stdout.toString()).toContain("Successfully marked 2 tasks");

    const content = fs.readFileSync(tempMasterPath, "utf8");
    expect(content).toContain("- [x] [TASK-001] Do A (commit: 123abc4)");
    expect(content).toContain("- [x] [TASK-002] Do B (commit: 123abc4)");
    expect(content).toContain("- [ ] [TASK-003] Do C");
  });

  test("should fail if missing arguments", () => {
    const { stderr, exitCode } = spawnSync(["bun", "run", scriptPath]);
    expect(exitCode).toBe(1);
    expect(stderr.toString()).toContain("Usage:");
  });
});
