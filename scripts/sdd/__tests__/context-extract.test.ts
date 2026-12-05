import { expect, test, describe, beforeAll, afterAll } from "bun:test";
import { spawnSync } from "bun";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";

describe("context-extract CLI", () => {
  const dummyFilePath = path.join(os.tmpdir(), "context-extract-dummy.md");

  beforeAll(() => {
    const dummyContent = `# Introducción
Este es un texto de introducción.
## Sección 1
Contenido de la sección 1.
Línea 2 de sección 1.
### Subsección 1.1
Algo en la subsección.
## Sección 2
Contenido de sección 2.
# Conclusión
Fin.
`;
    fs.writeFileSync(dummyFilePath, dummyContent);
  });

  afterAll(() => {
    if (fs.existsSync(dummyFilePath)) {
      fs.unlinkSync(dummyFilePath);
    }
  });

  test("should extract a section by exact header match", () => {
    const proc = spawnSync(["bun", "run", "scripts/sdd/context-extract.ts", dummyFilePath, "Sección 1"]);
    const output = proc.stdout.toString();
    expect(proc.exitCode).toBe(0);
    expect(output).toContain("## Sección 1");
    expect(output).toContain("Contenido de la sección 1.");
    expect(output).toContain("### Subsección 1.1");
    expect(output).not.toContain("## Sección 2");
  });

  test("should extract a section by partial match (case-insensitive)", () => {
    const proc = spawnSync(["bun", "run", "scripts/sdd/context-extract.ts", dummyFilePath, "sección 2"]);
    const output = proc.stdout.toString();
    expect(proc.exitCode).toBe(0);
    expect(output).toContain("## Sección 2");
    expect(output).toContain("Contenido de sección 2.");
    expect(output).not.toContain("Fin.");
  });

  test("should fail if not enough arguments", () => {
    const proc = spawnSync(["bun", "run", "scripts/sdd/context-extract.ts"]);
    expect(proc.exitCode).toBe(1);
    expect(proc.stderr.toString()).toContain("Usage: bun run");
  });

  test("should fail if file does not exist", () => {
    const proc = spawnSync(["bun", "run", "scripts/sdd/context-extract.ts", "/tmp/non-existent-file.md", "Section"]);
    expect(proc.exitCode).toBe(1);
    expect(proc.stderr.toString()).toContain("ERROR: File does not exist");
  });

  test("should fail if section not found", () => {
    const proc = spawnSync(["bun", "run", "scripts/sdd/context-extract.ts", dummyFilePath, "Sección Mágica"]);
    expect(proc.exitCode).toBe(1);
    expect(proc.stderr.toString()).toContain("ERROR: Section matching 'Sección Mágica' not found");
  });
});
