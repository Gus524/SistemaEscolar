---
name: frontend-tech-stack
description: Authorized runtime environments, Angular 22 DI rules (@Service vs @Injectable), Signal Forms, and Error Interceptor invariants.
domain: frontend
---

# Overview & Topology
Defines the authorized runtime, dependency injection standards, reactive form conventions, and state synchronization invariants across all Angular 22 frontend applications and Nx libraries.

# Specifications & Contracts

## 1. Package Manager & Tools
- **Manager:** `bun` / `bunx` (MANDATORY). `npm` and `yarn` are FORBIDDEN.

## 2. Dependency Injection & Service Decorators
- **Singleton Services:** Services in `api/` and `repository/` MUST use `@Service()` decorator.
- **Scope-Bound Facades:** `@Injectable()` is reserved strictly for non-singleton Facade patterns or scope-bound component providers.

## 3. Reactive Forms (Angular 22 Signal Forms)
- **Signal Forms:** Forms MUST use `@angular/forms/signals` (`form()`, `linkedSignal()`, `formField`, `required`, `minLength`, `min`).
- **Forbidden:** Obsolete `FormGroup`, `FormControl`, `FormBuilder`, and `ReactiveFormsModule` from `@angular/forms` are STRICTLY FORBIDDEN in presentational components.

## 4. State & Error Handling Strategy
- **Queries:** Read-only data operations MUST use `httpResource` or direct `api/` services.
- **Commands & Mutators:** Write operations (`POST`, `PUT`, `DELETE`) MUST pass through Repository services in `repository/`.
- **Global Error Interceptor:** Non-2xx HTTP errors are handled globally by `HttpErrorInterceptor`. Command Services and Components MUST NOT implement local `try/catch` or error handlers for speculative UI states.
- **Real-Time Backend State:** Upon successful command execution, Command Services MUST trigger `.reload()` on `httpResource` / state Signals. Speculative optimistic local state mutations are FORBIDDEN.

# Invariant Constraints

1. Component change detection relies purely on Signal reactivity. `zone.js` dependencies are FORBIDDEN.
2. `ChangeDetectionStrategy.OnPush` is omitted on components as zoneless Signal change detection is default in Angular 22.
