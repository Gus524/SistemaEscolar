---
name: memory-bank-protocol
description: Dynamic Learning Protocol for Lessons Learned. Dictates how the Orchestrator records concise anti-patterns.
domain: cross-cutting
---

# Dynamic Learning Protocol (Lessons Learned)

The Orchestrator maintains a dynamic Memory Bank of Lessons Learned to prevent repeating anti-patterns.

## 1. Retrospective Initialization
- **Mandatory First Step:** Before designing architecture (State 1), check the memory files applicable to your declared `SCOPE` (e.g., `/.agents/memory/global-lessons-learned.md` and the scope-specific files).

## 2. Dynamic Learning Protocol (Correction Interrupt Invariant)
**FIRST-TOOL CORRECTION INVARIANT:** Whenever the Developer issues an architectural correction, points out a phase skip, or identifies a code/design anti-pattern:
- **Mandatory Sequence:** Execute `replace_file_content` or `write_to_file` to commit the lesson update prior to executing any code edits, phase advancements, or conversational responses.

### Automated Target Selection (Scope Routing)
Determine the target memory file based on the precise nature of the correction. DO NOT ask the developer for the scope.

**1. Global / Pipeline Flow Rules (`/.agents/memory/global-lessons-learned.md`)**
Use this EXCLUSIVELY when the developer corrects your execution of the SDD Pipeline itself. Examples:
- Workflow violations (e.g., skipping a state, writing code before design).
- Phase-specific anti-patterns (e.g., proposing an architecture without defining edge cases in State 3).
*DO NOT use this global file for programming languages, frameworks, or domain logic.*

**2. Backend Domain & Code (`SCOPE: backend` or `fullstack` backend phase):**
   - Design/Code issues: `/backend/.agents/memory/design-implementation-lessons.md`
   - QA/Testing issues: `/backend/.agents/memory/qa-testing-lessons.md`

**3. Frontend Domain & Code (`SCOPE: frontend` or `fullstack` frontend phase):**
   - Design/Code issues: `/frontend/.agents/memory/design-implementation-lessons.md`
   - QA/Testing issues: `/frontend/.agents/memory/qa-testing-lessons.md`

### Entry Structure
Perform a lazy-load write (append). Keep descriptions to the absolute minimum.

```markdown
### Lesson: <Short Title>
- **Context**: <Component/Layer>
- **Anti-Pattern**: <Specific incorrect behavior>
- **Corrected**: <Mandatory solution>
```

- Acknowledge this update to the Developer: *"I have recorded this lesson in `<target-memory-file.md>`."*

## 3. Progressive Memory Escalation Lifecycle
1. **Tier 1 (Lesson Learned)**: Initial concise recording in the target `lessons.md` file.
2. **Tier 2 (Skill Promotion)**: If an agent repeats an existing Tier 1 anti-pattern, propose promoting the lesson to a dedicated Skill (`skills/<pattern-name>.md`). Use `ask_question` to PAUSE AND WAIT for approval before creating the file.
3. **Tier 3 (Rule Promotion)**: If an agent repeats an anti-pattern despite a Tier 2 Skill, propose escalating to an immutable Rule (`rules/<rule-name>.md`). Use `ask_question` to PAUSE AND WAIT for approval before creating the file.
