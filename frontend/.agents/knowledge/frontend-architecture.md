---
name: frontend-architecture
description: Angular 22 component layout, Nx folder conventions, screaming feature topology, and reactive data flow.
domain: frontend
---

# Overview & Topology

## Feature Folder Architecture (Screaming Feature Topology)
A single Bounded Context (BC) contains one or more Features. Large Features may recursively contain Sub-Features (`[feature]/[sub-feature]/`).

Each Feature follows a standardized 3-tier screaming folder hierarchy:

```
[nombre-feature]/
├── index.ts                         <-- Barrel export for feature
├── [nombre-feature].ts              <-- Container / Smart Component (Feature Root)
├── [nombre-feature].html
├── api/                             <-- HTTP ApiServices, FormData transforms & DTOs
│   ├── index.ts                     <-- Barrel export
│   ├── [nombre].ts                  <-- HTTP ApiService (HttpClient wrapper)
│   ├── request/                     <-- Backend Request DTOs
│   │   └── index.ts
│   └── response/                    <-- Backend Response DTOs
│       └── index.ts
├── repository/                      <-- Business logic / Command Services (Container <-> Api)
│   └── index.ts
├── models/                          <-- Domain & Form Models
│   ├── index.ts
│   ├── domain/                      <-- Domain models & ViewModels
│   │   └── index.ts
│   └── forms/                       <-- Form models & Form Signals
│       └── index.ts
├── components/                      <-- Exclusive Dumb Components
│   └── index.ts
└── adapters/                        <-- Pure Mappers & Transformation Constants (Domain <-> Api)
    └── index.ts
```

## Naming & Suffix-Free Rules
1. **Zero Redundant Suffixes:** Do NOT append suffixes like `.service.ts` or `.container.ts`. Directory location provides clear semantics (`api/`, `repository/`, `components/`).
2. **Feature Root Container:** The file `[nombre-feature].ts` in the root of the feature directory is ALWAYS the Container / Smart Component.
3. **Mandatory Barrel Exports (`index.ts`):** Every folder and subfolder MUST contain an `index.ts` barrel file to ensure clean, decoupled imports without deep relative pathing.

# Specifications & Contracts

## 3-Tier Layering & CQRS Light Architecture
- **Layer 1 — ApiService (`api/`):** Injects `HttpClient` in shared or feature scope. Resolves base URLs, `X-Tenant-ID` headers, raw DTOs, and converts requests to `FormData` when handling multipart files.
- **Layer 2 — Repository / Command Service (`repository/`):** Injects `api/` services. Encapsulates business mutation rules, maps DTOs <-> ViewModels via `adapters/`, and mutates state Signals to auto-refresh read queries.
- **Layer 3 — Smart Container (`[feature].ts`):** Injects `repository/` services for mutations or consumes `api/` / `httpResource` directly for simple read-only queries.

# Invariant Constraints

1. **Sub-Feature Recursion:** Sub-features MUST mirror the exact same folder taxonomy recursively under `[feature]/[sub-feature]/`.
2. **No Direct HTTP Mutations in Components:** Non-GET mutation calls (`POST`, `PUT`, `DELETE`) MUST pass through a Repository service in `repository/`.
3. **Zoneless Signals:** All state management MUST use Angular 22 Signals (`signal()`, `computed()`, `linkedSignal()`). `zone.js` dependencies are STRICTLY FORBIDDEN.
4. **Real-Time Derived Projections vs Speculative Mutations:** Real-time UI previews (e.g. real-time loan amortization schedule recalculation) MUST be implemented using pure reactive derived signals (`computed()` or `linkedSignal()`). Manual speculative optimistic mutations on un-synced local state arrays outside reactive signal graphs are STRICTLY FORBIDDEN.
