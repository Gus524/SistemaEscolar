---
name: orchestrator-backend-ddd
description: Strategic DDD rules and guidelines for designing C# Hexagonal Architecture specs and backend task matrices. Use when the Orchestrator assumes SCOPE: backend or SCOPE: fullstack.
---

# Backend Strategic DDD System Design Skill

Strategic system design rules and guidelines for the Orchestrator when producing C# Hexagonal Architecture specifications (`design.md`) and task routing matrices (`tasks.md`).

## When to use this skill

- Use this skill when the developer declares `SCOPE: backend` or `SCOPE: fullstack`.
- Use this skill during Phases 1 to 4 when designing C# domain contracts, aggregate roots, or CQRS handlers.
- Use this skill when generating level 2 task matrices assigned to `tactical-ddd-modeler` or `acl-legacy-integration-expert`.

## How to use it

### 1. Mandatory `domain_impact` Declaration

Every backend `design.md` artifact MUST begin with:
```yaml
domain_impact:
  domain_model_changed: true | false
  abstractions_changed: true | false
  target_bc: "<BoundedContextName>"
```

### 2. Task Routing Matrix Formatting

All task items in `tasks.md` MUST follow the strict routing format:
`- [ ] [TASK-001] [AGENT: tactical-ddd-modeler] Create PlantillaPrestamo aggregate root... (Ref: design.md#PlantillaPrestamo)`
`- [ ] [TASK-002] [AGENT: acl-legacy-integration-expert] [DEPENDS: TASK-001] Implement ILoanRepository... (Ref: design.md#ILoanRepository)`

### 3. Local TDD Scenarios Mandate

For every Aggregate, Handler, or Adapter specified in `design.md`, include a `### Local TDD Scenarios` subsection detailing business test cases in Given-When-Then format.
