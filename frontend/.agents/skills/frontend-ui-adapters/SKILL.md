---
name: frontend-ui-adapters
description: Technical blueprints for HTTP ApiServices (@Service), FormData transformations, DTO Mappers, and Repository Command Services. Use when building frontend API integration, data mappers, or repository services.
---

# Frontend UI Adapters & Data Access Skill

Implementation patterns for 3-tier frontend data access: `api/` services wrapping HTTP/FormData, `adapters/` pure mappers, and `repository/` business command services.

## When to use this skill

- Use this skill when authoring HTTP `api/` services with `@Service()` and `httpResource`.
- Use this skill when writing pure mapper functions inside `adapters/`.
- Use this skill when creating Repository command services inside `repository/`.

## How to use it

### 1. Technical Rules & Blueprints

1. **`api/` Services:** Wrap HTTP operations using `@Service()`, handling headers and converting multipart payloads to `FormData`.
2. **`adapters/` Mappers:** Pure functions converting `api/response` DTOs to `models/domain` ViewModels.
3. **`repository/` Services:** Inject `api/` services, execute business mutations via `subscribe()`, and call `.reload()` on `httpResource` to reflect real-time backend state. Do NOT catch errors locally (handled by Global Interceptor) or perform optimistic local state mutations.

```typescript
// Repository Command Service (repository/prestamo.ts)
@Service()
export class PrestamoRepository {
  private api = inject(PrestamoApi);
  readonly prestamos = this.api.prestamosResource;

  solicitar(form: PrestamoFormModel, archivo?: File): void {
    const request: PrestamoRequest = { rfc: form.rfc, monto: form.monto };
    this.api.solicitar(request, archivo).subscribe({
      next: () => this.prestamos.reload()
    });
  }
}
```
