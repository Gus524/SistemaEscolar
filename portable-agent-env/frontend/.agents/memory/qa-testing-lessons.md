---
scope: frontend-qa-testing
description: Frontend component, signal state, and UI testing lessons for Jest and Component Harnesses.
---

# Frontend QA & Testing Lessons Learned Registry

This registry records rejected antipatterns and mandatory corrected behaviors logged exclusively by the Global Architect Orchestrator.

## Anti-Patterns & Corrected Behaviors

### Lesson: QA Enforcement of Frontend Ubiquitous Language
- **Context**: Qualitative QA Audit (Code Quality)
- **Anti-Pattern**: QA agents bypassing Ubiquitous Language checks for the frontend under the assumption that it only applies to backend domains.
- **Corrected**: QA agents MUST strictly verify that frontend domain models, types, and properties use Spanish identifiers, aligning perfectly with the backend's Ubiquitous Language.

### Lesson: QA Enforcement of DTO Directory Structures
- **Context**: Qualitative QA Audit (Code Quality)
- **Anti-Pattern**: Passing a QA audit when Request/Response DTOs are mixed within the root `models` directory.
- **Corrected**: QA agents MUST verify that Request and Response DTOs are properly isolated in dedicated subfolders (e.g., `api/requests`, `api/responses`) rather than cluttering generic domain models.

### Lesson: QA Enforcement of Framework Decorators
- **Context**: Qualitative QA Audit (Code Quality)
- **Anti-Pattern**: Ignoring the usage of `@Injectable({ providedIn: 'root' })` on API services.
- **Corrected**: QA agents MUST flag the usage of generic injectables for API services and enforce the strictly required `@Service` decorator during the audit.
