---
name: frontend-atomic-design
description: Screaming Feature directory structure, Container/Presentational separation, sub-features, and SCSS encapsulation. Use when organizing frontend component hierarchies and sub-features.
---

# Frontend Atomic Design & Structure Skill

Rules for Angular 22 Screaming Feature directory structures, Smart Container roots, and presentational Dumb components in `components/`.

## When to use this skill

- Use this skill when creating new Angular 22 presentational components or smart feature container pages.
- Use this skill when structuring feature folder trees (`api/`, `repository/`, `models/`, `components/`, `adapters/`).
- Use this skill when managing sub-feature recursion under `[feature]/[sub-feature]/`.

## How to use it

### 1. Technical Rules

1. **Feature Root Container:** `[feature-name].ts` at the root of a feature directory is ALWAYS the Smart Container component handling routing and repository integration.
2. **Dumb Components (`components/`):** Components inside `components/` MUST be purely presentational. Injecting services, repositories, or `HttpClient` inside `components/` is prohibited. Communication occurs strictly via `input()`, `output()`, and `model()`.
3. **Sub-Feature Recursion:** Large features contain nested sub-features under `[feature]/[sub-feature]/`, each with its own `index.ts` barrel file.
4. **Barrel Exports:** Every directory level MUST expose an `index.ts` file.
