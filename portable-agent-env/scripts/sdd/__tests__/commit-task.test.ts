import { expect, test, describe } from "bun:test";
import { spawnSync } from "bun";

describe("commit-task CLI", () => {
  const scriptPath = "scripts/sdd/commit-task.ts";

  test("should fail if no arguments provided", () => {
    const { stderr, exitCode } = spawnSync(["bun", "run", scriptPath]);
    expect(exitCode).toBe(1);
    expect(stderr.toString()).toContain("Usage: bun run scripts/commit-task.ts");
  });

  test("should fail if arguments are missing", () => {
    const { stderr, exitCode } = spawnSync(["bun", "run", scriptPath, "--task=T-123", "--scope=backend"]);
    expect(exitCode).toBe(1);
    expect(stderr.toString()).toContain("Usage: bun run scripts/commit-task.ts");
  });
});
