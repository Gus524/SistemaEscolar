---
name: domain-error-policy
description: Mandatory backend architectural policy governing domain error handling, Error struct, static Spanish catalogs, and using static syntax.
scope: backend
type: architectural-policy
---

# Intent & Application Scope
Governs domain invariant failure signaling across all backend C# modules (`Core.SharedKernel` and all Bounded Contexts).

# Technical Rules & Red Lines

1. **Mandatory Base Error Struct (`Error`):**
   - ALL domain errors MUST use `Core.SharedKernel.Domain.Errors.Error`:
     `public readonly record struct Error(string Clave, string Mensaje);`
   - Raw string exceptions or ad-hoc custom exception classes wrapping strings are STRICTLY FORBIDDEN.

2. **Strict Domain Exception (`DomainException`):**
   - Invariant violations MUST throw `DomainException` passing a typed `Error`:
     `throw new DomainException(Error error);`
   - Raw string constructor `DomainException(string)` is FORBIDDEN for new domain code.

3. **Static Spanish Error Catalogs per Module/BC:**
   - Every Bounded Context and Value Object module MUST define a static error catalog in `Domain/Errors/` (e.g., `ErroresDinero.cs`, `ErroresPrestamo.cs`, `ErroresUsuario.cs`).
   - Catalog fields MUST be `public static readonly Error`:
     ```csharp
     public static class ErroresPrestamo
     {
         public static readonly Error PrestamoInactivo = new(
             "Prestamo.PrestamoInactivo",
             "Solo se pueden procesar movimientos en préstamos activos.");
     }
     ```

4. **Idiomatic Call Site Standard (`using static`):**
   - Aggregates, Entities, and Value Objects MUST import error catalogs via `using static` and throw directly using Spanish identifiers:
     ```csharp
     using static Core.SharedKernel.Domain.Errors.ErroresPrestamo;

     if (Estado != TipoEstadoPrestamo.Activo)
         throw new DomainException(PrestamoInactivo);
     ```

5. **Ubiquitous Language Mandate:**
   - Error identifiers (`PrestamoInactivo`, `MontoMenorACero`) and message texts MUST be in **Spanish**.
   - Do NOT introduce English category enums (`ErrorType.Validation`) or HTTP status codes inside the Core Domain layer.
