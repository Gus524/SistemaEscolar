import { describe, expect, test } from 'bun:test';
import { validateAgentFormat, validateSkillFormat } from '../validate-formats';
import { detectRuleDuplication, detectNGramDuplicates } from '../validate-dry';
import { validateAgentScriptUsage } from '../validate-sdd-script-usage';

describe('Agent Governance Linters', () => {
  describe('Format Validator', () => {
    test('should reject agent frontmatter with non-standard key', () => {
      const invalidAgent = `---
name: invalid-agent
sddPhase: invalid-phase
description: Invalid agent
---
# Invalid Agent
`;
      const errors = validateAgentFormat('test/agent.md', invalidAgent);
      expect(errors.length).toBeGreaterThan(0);
      expect(errors[0].rule).toBe('agent-invalid-frontmatter-key');
    });

    test('should validate compliant agent frontmatter', () => {
      const validAgent = `---
name: valid-agent
mainAgent: false
subagent: true
model: flash
description: Valid agent description
role: Valid Role
tools:
  - view_file
knowledge:
  - /.agents/rules/global-orchestration.md
---
# Valid Agent Role
`;
      const errors = validateAgentFormat('test/agent.md', validAgent);
      expect(errors.length).toBe(0);
    });

    test('should reject skill description without trigger condition', () => {
      const invalidSkill = `---
name: my-skill
description: Performs code analysis without specifying when to use it.
---
# Title
## When to use this skill
- case 1
## How to use it
- step 1
`;
      const errors = validateSkillFormat('test/SKILL.md', invalidSkill);
      expect(errors.length).toBeGreaterThan(0);
      expect(errors[0].rule).toBe('skill-description-missing-trigger');
    });

    test('should validate compliant skill format', () => {
      const validSkill = `---
name: my-skill
description: Does something useful. Use when you need to run X or Y.
---
# Title
## When to use this skill
- Case 1
## How to use it
- Step 1
`;
      const errors = validateSkillFormat('test/SKILL.md', validSkill);
      expect(errors.length).toBe(0);
    });
  });

  describe('DRY Validator', () => {
    test('should detect verbatim Claim-Check template duplication in agent', () => {
      const duplicateAgent = `---
name: dup-agent
description: Test
---
# Title
===CLAIM_CHECK_START===
status: "SUCCESS" | "FAILURE"
artifact_type: "discovery" | "scout"
===CLAIM_CHECK_END===
`;
      const errors = detectRuleDuplication('.agents/agents/dup.md', duplicateAgent);
      expect(errors.length).toBeGreaterThan(0);
      expect(errors[0].rule).toBe('dry-claim-check-duplication');
    });

    test('should detect 6-gram duplicate blocks across files', () => {
      const contentA = 'the quick brown fox jumps over the lazy dog repeatedly in the forest';
      const contentB = 'a wild animal where the quick brown fox jumps over the lazy dog repeatedly in nature';

      const map = new Map<string, string>();
      map.set('fileA.md', contentA);
      map.set('fileB.md', contentB);

      const warnings = detectNGramDuplicates(map, 6);
      expect(warnings.length).toBeGreaterThan(0);
      expect(warnings[0].rule).toBe('dry-ngram-duplicate-block');
    });
  });

  describe('SDD Script Usage Validator', () => {
    test('should reject raw unscoped dotnet test command in agent prompt', () => {
      const invalidAgentPrompt = `---
name: invalid-runner
description: Test
---
# Title
Run dotnet test directly in shell loops.
`;
      const registered = new Set(['test:scoped']);
      const errors = validateAgentScriptUsage('agents/runner.md', invalidAgentPrompt, registered);
      expect(errors.length).toBeGreaterThan(0);
      expect(errors[0].rule).toBe('sdd-unscoped-test-command');
    });

    test('should reject unregistered bun run scripts', () => {
      const invalidAgentPrompt = `---
name: invalid-runner
description: Test
---
# Title
Execute bun run unregistered:script to build code.
`;
      const registered = new Set(['test:scoped']);
      const errors = validateAgentScriptUsage('agents/runner.md', invalidAgentPrompt, registered);
      expect(errors.length).toBeGreaterThan(0);
      expect(errors[0].rule).toBe('sdd-unregistered-script');
    });
  });
});
