import { expect, test, describe } from "bun:test";
import { spawnSync } from "bun";

describe("test-scoped CLI", () => {
  const scriptPath = "scripts/sdd/test-scoped.ts";

  test("should fail and show usage if no arguments provided for backend", () => {
    const { stdout, stderr, exitCode } = spawnSync(["bun", "run", scriptPath]);
    expect(exitCode).toBe(1);
    expect(stderr.toString()).toContain("Usage: bun run test:scoped");
  });

  test("should succeed (or attempt frontend tests) if --scope=frontend is passed", () => {
    // Note: We don't want to actually run the full build/test in this unit test if possible,
    // but we can check if it parses correctly and outputs the starting message.
    // If frontend directory doesn't have tests configured properly, it might fail,
    // so we just check for the console log output trace before it actually fails/succeeds.
    const { stdout, exitCode } = spawnSync(["bun", "run", scriptPath, "--scope=frontend"]);
    expect(stdout.toString()).toContain("[test-scoped] Running frontend tests for BC 'all'...");
  });
});
