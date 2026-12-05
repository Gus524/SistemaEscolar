---
name: angular-nx-reactivity
description: Architectural linters for Angular 22, Nx monorepo boundaries, Screaming Feature topology, and Signal reactivity. Use when building Angular 22 feature structures or checking monorepo boundaries.
---

# Angular Nx Reactivity Skill

Architectural rules for Angular 22 Nx monorepos, Bounded Context mirroring, screaming feature folder layouts, mandatory barrel exports, and zoneless Signal reactivity.

## When to use this skill

- Use this skill when scaffolding Angular 22 features or Nx libraries in `libs/[context]/`.
- Use this skill when auditing folder structures (`api/`, `repository/`, `models/`, `components/`, `adapters/`).
- Use this skill when enforcing mandatory barrel exports (`index.ts`) across all feature directories.

## How to use it

### 1. Technical Rules

1. **Bounded Context Mirroring:** Nx libraries in `libs/[context]/` MUST mirror backend Bounded Contexts 1:1.
2. **Screaming Feature Directory Layout:** Features MUST strictly use sub-folders: `api/`, `repository/`, `models/`, `components/`, `adapters/`. Redundant file suffixes (`.service.ts`, `.container.ts`, `.component.ts`) are forbidden.
3. **Mandatory Barrel Exports (`index.ts`):** Every feature folder and subfolder MUST expose an `index.ts` barrel file. Deep relative imports bypassing `index.ts` are strictly prohibited.
4. **CQRS Light Separation:** Read queries may consume `api/` services or `httpResource` directly. Write mutations (`POST`, `PUT`, `DELETE`) MUST pass through a Repository service in `repository/`.
