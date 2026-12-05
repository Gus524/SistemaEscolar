---
name: trade-off-analysis
description: Operational directives for formulating architectural options, analyzing technical debt, and structuring developer consultations. Use when a change has structural impact (adr:check reports ADR_REQUIRED or the intent touches layers, ports or dependencies) and options must be presented to the developer before HITL 1.
---

# Trade-Off Analysis Skill

Framework for evaluating architectural options, analyzing technical debt, and presenting structured trade-off evaluations to the human developer.

## When to use this skill

- Use this skill during ODD Phase 1, before writing `intent.md`, when the change alters layers, ports, dependencies or Bounded Context boundaries.
- Use this skill in Phase 4 to justify the decision recorded in an ADR.
- Use this skill when evaluating architectural alternatives for cross-cutting or complex domain changes.
- Use this skill when comparing design options across complexity, advantages, technical debt, and OCP impact.

## How to use it

### 1. Options Spectrum & Dimension Evaluation

1. **Zero Unilateral Decisions:** The Orchestrator MUST NEVER select an architecture without explicit developer approval.
2. **Dynamic Options Spectrum (2 to 4 Options):**
   - **Low Complexity:** Present 2 distinct viable paths.
   - **Medium/High Complexity:** Present 3 to 4 distinct architectural options (e.g., Direct Refactor vs. Async Domain Event vs. Anti-Corruption Layer vs. Read-Projection SQL View).
3. **Dimension Evaluation Mandate:** Evaluate every option across Pros, Cons, Technical Debt, and Bounded Context Impact.

### 2. Comparison Table Template

Output the trade-off evaluation using this markdown table before asking the developer to choose (HITL):

| Approach | Advantages | Complexity & Tech Debt | OCP / Maintainability Impact | Recommendation |
| :--- | :--- | :--- | :--- | :--- |
| **Option A: [Name]** | [2-3 benefits] | [Specific debt/complexity] | [Impact on Open/Closed Principle] | [Strongly Recommended / Not Recommended] |
| **Option B: [Name]** | [2-3 benefits] | [Specific debt/complexity] | [Impact on Open/Closed Principle] | [Strongly Recommended / Not Recommended] |
