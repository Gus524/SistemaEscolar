---
scope: frontend-design-impl
description: Frontend Angular 22 SignalStore reactivity, Signal Forms, HttpServices, and Nx library topology lessons.
---

# Frontend Design & Implementation Lessons Learned Registry

This registry records rejected antipatterns and mandatory corrected behaviors logged exclusively by the Global Architect Orchestrator.

## Anti-Patterns & Corrected Behaviors

### Lesson: BC Isolated API Services over Global API Service
- **Context**: Data Access Layer (`libs/shared/data-access`)
- **Anti-Pattern**: Using a single global `ApiService` for all Bounded Contexts.
- **Corrected**: Each Bounded Context (and IAM) must implement its own isolated API service. They only share the strict injection of the `API_URL` token and utility functions like `parseApiData`.

### Lesson: API Service Decorator
- **Context**: Dependency Injection
- **Anti-Pattern**: Using standard `@Injectable({ providedIn: 'root' })` for API services.
- **Corrected**: API services must use the `@Service` decorator.

### Lesson: Centralized Alert Interceptors
- **Context**: Interceptors (`api-success`, `api-error`)
- **Anti-Pattern**: Components repeating logic to show alerts on success (mutations) or errors.
- **Corrected**: Encapsulate SweetAlert in an `AlertService` and implement `api-success.interceptor.ts` (for POST, PUT, DELETE) and `api-error.interceptor.ts` to handle UI notifications globally. Use `HttpContextToken` like `NO_ALERT` to selectively bypass these.

### Lesson: Unified Token & Refresh Interceptor
- **Context**: Token Interceptor
- **Anti-Pattern**: Implementing token injection without refresh logic or dropping the pipeline on 401.
- **Corrected**: The token interceptor must encapsulate both token injection and 401 refresh logic, returning `auth.newRefreshToken()` via switchMap and catching errors to trigger `auth.logout()`.

### Lesson: parseApiData and httpResource Constraints
- **Context**: Data Access Layer (`httpResource` vs `HttpClient`)
- **Anti-Pattern**: Using `parseApiData<T>` globally for all HTTP calls.
- **Corrected**: `parseApiData<T>` is exclusively for `httpResource` (GET requests) returning signals natively. Mutations (POST, PUT, DELETE) must use traditional `HttpClient` returning observables wrapped in `ApiResponse<T>`.

### Lesson: Frontend Module Topologies
- **Context**: Boundary Segregation
- **Anti-Pattern**: Placing all interceptors and services in a generic `shared` directory.
- **Corrected**: The `tokenInterceptor` belongs specifically in the `IAM` Bounded Context. `HttpContextToken` files (e.g., `public.context.ts`, `no-alert.context.ts`) belong in `shared/data-access`. The `AlertService` belongs in `shared/ui`.

### Lesson: Strict API Boundary Mapping (Domain vs DTOs)
- **Context**: API Services & Domain Isolation
- **Anti-Pattern**: Returning `Observable<ApiResponse<T>>` directly from API service methods to UI/state components, coupling domain logic with network contracts.
- **Corrected**: API service methods MUST expose only Domain models (`TDomain`). Internally, they must use adapters to map `TDomain` -> `TRequest` for outgoing payloads, execute the `http.post<ApiResponse<TResponse>>`, and map `TResponse` -> `TDomain` before returning `Observable<TDomain>`. This strictly isolates the domain from backend contract mutations.

### Lesson: Frontend Ubiquitous Language
- **Context**: Domain Models in Frontend
- **Anti-Pattern**: Treating Ubiquitous Language as "backend-only" and allowing English identifiers in frontend domain models.
- **Corrected**: Ubiquitous Language and Spanish identifiers MUST be strictly enforced in frontend domain models and interfaces, exactly as in the backend.

### Lesson: DTO Directory Organization
- **Context**: Bounded Context Folder Structure
- **Anti-Pattern**: Placing Request and Response DTOs inside a generic `models` folder within a BC.
- **Corrected**: Request and Response DTOs must NOT be placed in the root `models` folder. They must be organized in dedicated subfolders inside the `api` directory within the respective Bounded Context (e.g., `libs/iam/src/lib/api/requests`, `libs/iam/src/lib/api/responses`).

### Lesson: Angular 22 @Service Decorator Usage
- **Context**: Dependency Injection in Angular 22+
- **Anti-Pattern**: Using the legacy `@Injectable({ providedIn: 'root' })` or defining custom `@Service` wrappers.
- **Corrected**: Angular 22 introduces a native `@Service` decorator. It MUST be imported directly from `@angular/core` (`import { Service } from '@angular/core';`) and applied as `@Service()` on service classes.
