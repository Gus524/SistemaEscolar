# Agentic Environment Router & Execution Protocol

Welcome to the **Fideicomisos Migración Agentic Workspace**. This workspace is governed by a deterministic State-Driven Development (SDD) pipeline.

## 1. Primary Entrypoint & Governance Rules
All execution flows, state machine phase transitions, and governance contracts are defined in single-source-of-truth rules. Agents and orchestrators read context JIT based on the target domain:

* **Global Pipeline & State Machine:** Enforced via [global-orchestration.md](file:///.agents/rules/global-orchestration.md)
* **Memory & Lessons Learned Protocol:** Enforced via [memory-bank-protocol.md](file:///.agents/rules/memory-bank-protocol.md)
* **Master Orchestration Agent:** Governed by [global-architect-orchestrator.md](file:///.agents/agents/global-architect-orchestrator.md)

## 2. Mandatory JIT Context Hydration & Spec Initialization
Upon session start or scope declaration (`backend`, `frontend`, or `fullstack`), execute context loading and initialize the feature specification:

1. **JIT Context Reading:** Load `/.agents/agents/global-architect-orchestrator.md`, `/.agents/memory/global-lessons-learned.md`, and `/.agents/rules/memory-bank-protocol.md` via `view_file`.
2. **Spec Initialization:** Run `bun run spec:init --slug=<feature-slug> --scope=<scope>` to initialize phase tracking at Phase 1 (Exploration).

For detailed phase matrices, subagent claim-check rules, and TDD chunk execution, refer directly to `.agents/rules/`.


