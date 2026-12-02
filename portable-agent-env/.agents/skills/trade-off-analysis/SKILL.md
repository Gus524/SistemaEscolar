---
name: trade-off-analysis
description: Operational directives for formulating architectural options, analyzing technical debt, and structuring developer consultations. Use when presenting architectural options during Phase 2 Trade-Offs.
---

# Trade-Off Analysis Skill

Framework for evaluating architectural options, analyzing technical debt, and presenting structured trade-off evaluations to the human developer.

## When to use this skill

- Use this skill during Phase 2 (Trade-Offs) of the SDD pipeline before writing technical specifications (`design.md`).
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

Output the trade-off evaluation using this markdown table before invoking `ask_question`:

| Approach | Advantages | Complexity & Tech Debt | OCP / Maintainability Impact | Recommendation |
| :--- | :--- | :--- | :--- | :--- |
| **Option A: [Name]** | [2-3 benefits] | [Specific debt/complexity] | [Impact on Open/Closed Principle] | [Strongly Recommended / Not Recommended] |
| **Option B: [Name]** | [2-3 benefits] | [Specific debt/complexity] | [Impact on Open/Closed Principle] | [Strongly Recommended / Not Recommended] |
