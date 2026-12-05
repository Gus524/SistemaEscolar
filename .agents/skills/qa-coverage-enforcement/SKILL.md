---
name: qa-coverage-enforcement
description: Rules and execution commands for the Global QA Gatekeeper to enforce the 80% test coverage threshold. Use when executing Phase 6 QA verification or auditing test coverage across backend and frontend.
---

# QA Coverage Enforcement Skill

Rules and execution commands for the Global QA Gatekeeper to enforce the 80% test coverage threshold across the repository.

## When to use this skill

- Use this skill during Phase 6 (QA Audit) when evaluating global test suite coverage and overall system quality.
- Use this skill when verifying test coverage thresholds for backend or frontend scopes.
- Use this skill when completing the qualitative QA audit report (`qa-report.md`).

## How to use it

### 1. Mandatory Execution Protocol

1. Execute global QA coverage checks using the dedicated QA runner script:
   ```bash
   bun run qa:coverage --scope=<backend|frontend> --threshold=80
   ```
2. Do NOT use `test:scoped` for global QA evaluation; `test:scoped` is reserved for developer chunk-level checks.

### 2. Verification & Halt Invariants

- **Exit Code 0:** Coverage meets or exceeds the 80% threshold and all automated tests passed. Proceed to complete the qualitative audit sections in `qa-report.md`.
- **Exit Code 1:** Tests failed or global coverage fell below 80%. Immediately halt and emit a Claim Check payload indicating `FAILURE` with a summary of the deficit so the Orchestrator can alert the developer.
