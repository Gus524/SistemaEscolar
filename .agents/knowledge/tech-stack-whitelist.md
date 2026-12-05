---
name: tech-stack-whitelist
description: Authorized runtime environments, approved packages, and forbidden dependencies.
domain: cross-cutting
---

# Approved Technical Stack

This document defines global whitelist rules. For detailed technical stack constraints by domain, refer to:
- **Backend Stack (.NET 10 / C# 14):** [/backend/.agents/knowledge/backend-tech-stack.md](file:///backend/.agents/knowledge/backend-tech-stack.md)
- **Frontend Stack (Angular 22 / Nx):** [/frontend/.agents/knowledge/frontend-tech-stack.md](file:///frontend/.agents/knowledge/frontend-tech-stack.md)

## Global Whitelist Invariants
1. Package Manager: `bun` / `bunx` is mandatory across all tooling. Do not use `npm` or `yarn`.
2. Architecture Boundaries: Monolithic Modular layer boundaries and Bounded Context isolation must be strictly maintained.
