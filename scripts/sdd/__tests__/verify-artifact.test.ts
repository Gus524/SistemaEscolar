import { expect, test, describe } from "bun:test";
import { validateArtifactContent } from "../verify-artifact";

describe("verify-artifact", () => {
  describe("validateArtifactContent - manifest type", () => {
    test("should reject empty manifest", () => {
      const result = validateArtifactContent("   \n  \n", "manifest", "test.txt");
      expect(result.valid).toBe(false);
      expect(result.error).toContain("Artifact file is empty (0 bytes): test.txt");
    });

    test("should reject manifest with non-existent file", () => {
      const result = validateArtifactContent("backend/NonExistentFile.cs", "manifest", "test.txt");
      expect(result.valid).toBe(false);
      expect(result.error).toContain("references non-existent file");
    });

    test("should validate manifest with existing files (e.g. package.json)", () => {
      const result = validateArtifactContent("package.json\n# some comment", "manifest", "test.txt");
      expect(result.valid).toBe(true);
    });

    test("should ignore comments and empty lines in manifest", () => {
      const result = validateArtifactContent("\n# Comment\npackage.json\n\n", "manifest", "test.txt");
      expect(result.valid).toBe(true);
    });
  });

  describe("validateArtifactContent - other types", () => {
    test("should validate adr format correctly", () => {
      const adrContent = `# ADR-001\n## Context\n## Technical Justification\n## Accepted Technical Debt\n\nSome long text here to make it > 80 bytes long so that the length constraint is satisfied properly ok cool.`;
      const result = validateArtifactContent(adrContent, "adr", "test.txt");
      expect(result.valid).toBe(true);
    });

    test("should reject adr format without all headers", () => {
      const adrContent = `# ADR-001\n## Context\n## Accepted Technical Debt\n\nSome long text here to make it > 80 bytes long so that the length constraint is satisfied properly ok cool.`;
      const result = validateArtifactContent(adrContent, "adr", "test.txt");
      expect(result.valid).toBe(false);
      expect(result.error).toContain("missing mandatory headers");
    });
  });
});
