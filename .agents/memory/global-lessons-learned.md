---
scope: global
description: Global system architecture decisions, cross-domain API contracts, and pipeline workflow lessons.
---

# Global Architectural Lessons Learned Registry

This registry records rejected antipatterns and mandatory corrected behaviors logged exclusively by the Global Architect Orchestrator.

## Anti-Patterns & Corrected Behaviors

### Lesson: Mandatory QA Subagent Execution in State 6
- **Context**: SDD Pipeline State Machine / State 6 QA Gate
- **Anti-Pattern**: Prompting the Developer for QA approval or skipping the QA subagent invocation after execution or commit subagent relaunches.
- **Corrected**: Always invoke the dedicated QA subagent (`domain-quality-testing-expert` for backend or `frontend-qa-expert` for frontend) in State 6 to run tests, verify TDD scenarios, and emit the formal QA report/CLAIM_CHECK BEFORE prompting for QA approval or advancing to State 7 (ADR).

### Lesson: Mandatory SDD Governance Scripts Execution & Chunking
- **Context**: SDD Pipeline Execution / State Transition
- **Anti-Pattern**: Directly calling implementation subagents or completing code changes without executing governance scripts (`bun run chunk:tasks` and `bun run commit:task`).
- **Corrected**: Always execute `bun run chunk:tasks <tasks-file>`, dispatch task chunks to implementation subagents, and execute `bun run commit:task` with `files_manifest.txt` for task commits.

### Lesson: Mandatory Pipeline Transition to ADR/Spec Archive Closure Gate Post-QA Report
- **Context**: SDD Pipeline State Machine / Post-QA Gate
- **Anti-Pattern**: Halting or ending the session immediately upon receiving a successful QA report without advancing to the Spec Archiving and ADR Closure Gate.
- **Corrected**: Immediately upon receiving a successful QA report artifact, transition to the final System Memory Update & Spec Archiving / ADR Closure Gate (`bun run spec:archive` and developer prompt).

### Lesson: Strict Code Delegation Protocol for Bug Fixes
- **Context**: QA Execution & Test Fixes
- **Anti-Pattern**: The Orchestrator modifying application source code directly to fix failing tests or bugs.
- **Corrected**: The Orchestrator MUST strictly adhere to the execution boundaries. Code changes must ALWAYS be delegated to specialized coder subagents (e.g., `frontend-component-implementer`) by generating new tasks and chunks. The Orchestrator manages the pipeline, not the code.

### Lesson: QA Subagent Execution Boundaries
- **Context**: SDD Pipeline State Machine / Phase 6 QA
- **Anti-Pattern**: Instructing QA subagents to actively execute test scripts (`bun run test` or `bun run qa:coverage`).
- **Corrected**: QA subagents MUST NOT execute test scripts directly. Their sole responsibility is to validate the source code qualitatively and correctly populate/modify the `qa-report.md` artifact. Automated test coverage guarantees are enforced externally by the pipeline gating scripts.
