---
name: frontend-abstractions-catalog
description: Cross-cutting Angular abstractions, interceptors, tokens, and response envelopes for the frontend.
domain: frontend
---

# Shared Frontend Core Abstractions Catalog

| Abstraction | Layer / Path | Purpose | Mandatory Usage Rule |
| :--- | :--- | :--- | :--- |
| `ApiResponse<T>` | `libs/shared/models` | Standardized HTTP response envelope | ALL HttpServices (`api/`) MUST return `ApiResponse<T>` |
| `tenantInterceptor` | `libs/shared/data-access` | Multi-tenancy HTTP interceptor (`X-Tenant-ID`) | Registered globally in `providerCoreInfraestructure` |
| `tokenInterceptor` | `libs/shared/data-access` | Bearer JWT auth interceptor with bypass support | Registered globally in `providerCoreInfraestructure` |
| `BYPASS_AUTH` | `libs/shared/data-access` | HttpContextToken for unauthenticated endpoints | Use `publicContext()` for public endpoints bypass |
| `providerCoreInfraestructure` | `libs/shared/data-access` | Global HTTP infrastructure & zoneless provider | Mandatory registration in `app.config.ts` |
| `API_URL` | `libs/shared/data-access` | InjectionToken for backend base URL | Inject via `inject(API_URL)` in HttpServices |
| `TENANT_CONFIG` | `libs/shared/data-access` | InjectionToken for tenant configuration | Mandatory provider at tenant app root initialization |
