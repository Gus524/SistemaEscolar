# ADR-004: Global Frontend Architecture & Ubiquitous Language Enforcement

## Context
The frontend scope lacked a unified global architecture that aligned with the backend's DDD and Ubiquitous Language patterns. We needed to standardize API integration, domain model boundaries, and error/alert handling across Bounded Contexts.

## Technical Justification
1. **Strict API Boundary Mapping (Domain vs DTOs):** API Services (`TDomain -> TRequest`, `TResponse -> TDomain`) are mandated to strictly expose frontend domain models and isolate external network mutations from UI components.
2. **DTO Directory Organization:** Request and Response DTOs must be placed in `api/requests/` and `api/responses/` directories to prevent contamination of the root `models` folder.
3. **Ubiquitous Language Enforcement:** Frontend domain models, interfaces, and variables must strictly use Spanish identifiers to seamlessly map to the backend's ARs and domain glossary.
4. **Angular 22 Native `@Service`:** API Services and singletons must leverage the native `@Service()` decorator from `@angular/core` instead of legacy generic `@Injectable` wrappers.
5. **Unified Token Interceptor & Error Handling:** IAM handles `token.interceptor` with a behavior subject queue lock to manage concurrent refresh requests and redirect upon failure cleanly. 

## Accepted Technical Debt
Because the frontend currently lacks expansive test coverage on the isolated UI services, the test suite (`iam`) temporarily operates below the 80% coverage mark globally, pending additional unit tests on the new `AlertService` and `AuthState` RxJS streams. The pipeline QA thresholds may need adjustments or further coder allocation to clear this technical debt.
