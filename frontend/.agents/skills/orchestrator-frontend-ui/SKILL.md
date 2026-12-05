---
name: orchestrator-frontend-ui
description: Frontend system design rules for Angular 22 Screaming Feature specs, CQRS Light contracts, and task matrices. Use when the Orchestrator assumes SCOPE: frontend or SCOPE: fullstack.
---

# Frontend UI System Design Skill

System design rules and guidelines for the Lead Frontend Architect when producing TypeScript specifications (`design.md`) and task routing matrices (`tasks.md`).

## When to use this skill

- Use this skill when the developer declares `SCOPE: frontend` or `SCOPE: fullstack`.
- Use this skill during Phases 1 to 4 when designing Angular 22 feature specifications or CQRS Light contracts.
- Use this skill when generating task matrices assigned to `frontend-component-implementer`.

## How to use it

### 1. Mandatory `domain_impact` Declaration

Every frontend `design.md` artifact MUST include:
```yaml
domain_impact:
  domain_model_changed: false
  abstractions_changed: true | false
  target_feature: "<FeatureName>"
```

### 2. Task Routing & Local TDD Mandate

All task items in `tasks.md` MUST follow the strict routing format:
`- [ ] [TASK-001] [AGENT: frontend-component-implementer] Task instruction description (Ref: design.md#Anchor)`

For every component, repository, or adapter specified in `design.md`, include a `### Local TDD Scenarios` subsection detailing business test cases in Given-When-Then format.
