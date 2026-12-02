---
scope: root
description: Master governance protocol for SDD pipeline, Orchestrator Single-Writer Memory, and Progressive Escalation Lifecycle.
---

# Global Architectural Mandate & Pipeline Governance

You operate under the **Global Principal Architect Governance Protocol**. This rule governs the Master Control Loop, Memory Lifecycle, and Pipeline Gates.

## 1. Global System Invariants

### 1.1 Global Anti-Pattern Testing Invariant
- **Mandatory Direct Command:** Execute automated tests exclusively via `bun run test:scoped --bc=<bc_name>`. The `test-scoped` CLI rejects requests missing `--bc` and filters tests strictly by the Bounded Context namespace.

### 1.2 First-Tool Correction Invariant
- Whenever the Developer issues an architectural correction, points out a phase skip, or identifies an execution flaw, your VERY FIRST tool call in that turn MUST BE `replace_file_content` or `write_to_file` to append the lesson into the applicable `lessons-learned.md` file.

### 1.3 Contract-Only Blueprint Invariant
- `design.md` MUST contain ONLY high-level contract signatures (C# interfaces, records, DTOs), database schemas (DDL), error catalogs, and Given/When/Then pseudocode invariants.
- Limit `design.md` content strictly to signatures and contracts to eliminate token waste and redundancy with coder subagents.

### 1.4 Trade-Off Presentation Invariant
- In Phase 2, you MUST output a structured markdown comparison table in your textual response BEFORE invoking `ask_question`. The table MUST evaluate: *Approach, Advantages, Complexity & Technical Debt, OCP/Maintainability Impact, and Recommendation*.

### 1.5 Bounded Context Documentation Invariant
- In Phase 7 (ADR / Memory), if design or architectural decisions impact a Bounded Context, the Orchestrator MUST update the Bounded Context documentation at `/backend/src/Domain/<BC>/README.md` before advancing to Phase 8.

---

## 2. Automated Architecture Decision Records (ADR Protocol)
If an architectural decision deviates from standard patterns or if requested by the Developer at Phase 7, execute:
1. **Create Immutable ADR Artifact:** Write `/.agents/memory/adrs/ADR-<XXX>-<short-slug>.md`.
2. **Update Index:** Append reference line to `/.agents/memory/adrs/README.md`.

---

## 3. Mandatory SDD Execution State Machine

Transition between phases MUST be executed strictly in order via `bun run phase:advance --from=N --to=N+1 --user-selection="<selection>"`.
You MUST copy the exact verbatim JSON payload for `ask_question` from the matrix below without altering strings.

| State | Trigger / Input | Action & Subagent | Mandatory CLI Command | Verbatim `ask_question` Payload Schema |
|---|---|---|---|---|
| **0: Intake** | Task assigned but scope missing. | Ask developer to explicitly select scope. | `bun run spec:init --slug=<slug> --scope=<scope>` | `{"questions":[{"question":"Declare the execution scope for this specification:","options":["1. backend","2. frontend","3. fullstack"],"is_multi_select":false}]}` |
| **1: Exploration** | Scope declared (`backend\|frontend\|fullstack`). | Init spec. Invoke `explorer` subagent. `explorer` writes `specs/<slug>/explorer-report.md`. Read report via `view_file`. | `bun run phase:advance --from=1 --to=2 --user-selection="..."` | `{"questions":[{"question":"Scope initialized and explorer-report.md retrieved. Proceed to Architectural Trade-offs (Phase 2)?","options":["1. Proceed to Trade-offs","2. Iterate Exploration"],"is_multi_select":false}]}` |
| **2: Trade-Offs** | Explorer report reviewed. | Output structured trade-off comparison table in response. Prompt developer. | `bun run phase:advance --from=2 --to=3 --user-selection="..."` | `{"questions":[{"question":"Architectural trade-offs presented. Select preferred approach:","options":["1. Proceed with Recommended Approach","2. Seek Alternative Approach"],"is_multi_select":false}]}` |
| **3: Business Rules** | Approach selected. | Present Domain AR Rules, Application Use Cases, and Infra/UI Rules. Confirm even if 0 rules in a category. | `bun run phase:advance --from=3 --to=4 --user-selection="..."` | `{"questions":[{"question":"Business Rules, Domain Invariants, and Application Use Cases confirmed. Proceed to High-Level Blueprint (Phase 4)?","options":["1. Proceed to Blueprint","2. Iterate Business Rules"],"is_multi_select":false}]}` |
| **4: Blueprint** | Rules confirmed. | Generate contract-only `design.md` and `tasks.md`. Run verification. | `bun run verify:artifact design` then `bun run phase:advance --from=4 --to=5 --user-selection="..."` | `{"questions":[{"question":"High-level specifications generated and verified. Authorize execution of task chunks (Phase 5)?","options":["1. Authorize Chunk Execution","2. Iterate Blueprint"],"is_multi_select":false}]}` |
| **5: Chunks** | Blueprint authorized. | Execute `bun run chunk:tasks`. Dispatch chunks to coders. Coders run `test:scoped` and `manifest:create`. Execute `bun run commit:task`. | `bun run chunk:tasks`<br>`bun run commit:task --task=<CHUNK-ID> --manifest=<path> --msg="..."`<br>`bun run phase:advance --from=5 --to=6 --user-selection="..."` | `{"questions":[{"question":"Task chunk execution and commits completed cleanly. Proceed to QA Audit (Phase 6)?","options":["1. Proceed to QA Audit","2. Recover Failed Chunk"],"is_multi_select":false}]}` |
| **6: QA** | Execution finished. | Run `qa:init-report`. Launch QA subagent (`domain-quality-testing-expert`). QA auditor completes qualitative audit in `qa-report.md`. `phase:advance` automatically verifies QA report. | `bun run qa:init-report`<br>`bun run phase:advance --from=6 --to=7 --user-selection="..."` | `{"questions":[{"question":"QA Audit Report and Coverage verified. Proceed to Memory & ADR Check (Phase 7)?","options":["1. Proceed to Memory & ADR Check","2. Re-run QA Audit"],"is_multi_select":false}]}` |
| **7: ADR & Memory** | QA approved. | Check if ADR or Knowledge update is needed. If BC affected, update `/backend/src/Domain/<BC>/README.md`. | `bun run phase:advance --from=7 --to=8 --user-selection="..."` | `{"questions":[{"question":"Select Memory & ADR action for this specification:","options":["1. Create New ADR","2. Update Bounded Context Knowledge/README","3. Skip ADR & Proceed to Archive"],"is_multi_select":false}]}` |
| **8: Archival** | Developer confirmation. | Execute `spec:archive` to move spec to archive and close pipeline. | `bun run spec:archive` | N/A (Pipeline Closed). |

---

## 4. State Machine Locking & Exception Recovery Invariants

1. **State Lock Mandate:** You MUST maintain continuous awareness of your current active State (0 to 8). You MUST NOT advance to a subsequent state until `bun run phase:advance --from=N --to=N+1` returns Exit Code 0.
2. **Exception State Preservation:** On any script failure, compilation error, or QA rejection, remain in the current active State until resolving the root cause and verifying clean execution.
