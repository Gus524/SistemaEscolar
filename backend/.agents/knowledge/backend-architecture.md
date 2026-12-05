---
name: backend-architecture
description: Topología real de proyectos del backend, regla de dependencias vigente y deuda arquitectónica conocida.
domain: backend
---

# Arquitectura del backend (estado real)

Solución: `backend/SistemaEscolarBack/SistemaEscolarBack.sln` (.NET 8). Clean Architecture con un solo `Domain` compartido por todos los contextos.

## Proyectos y referencias actuales

| Proyecto | Rol (hexagonal) | Referencias de proyecto |
| :--- | :--- | :--- |
| `Domain` | Núcleo: entidades, value objects, enums | Ninguna |
| `Application` | Casos de uso (MediatR), puertos (`Interfaces/`), DTOs, especificaciones, validadores | `Domain` |
| `Persistence` | Adaptador de salida: EF Core 9 + MySQL, configuraciones, vistas, repositorios, migraciones, seeder | `Application`, `Common`, `Domain` |
| `Identity` | Adaptador de salida: autenticación JWT con ASP.NET Identity | `Application`, `Common`, `Persistence` |
| `Common` | `ApplicationUser` (usuario de Identity ligado a `Alumno`/`Docente`/`Gestion`) | `Application` |
| `WebApi` | Adaptador de entrada: controllers, middleware, composición (`Program.cs`) | `Application`, `Identity`, `Persistence` |
| `SistemaEscolar.UnitTests` | Pruebas unitarias (xUnit) | `Application`, `Domain`, `WebApi` |
| `SistemaEscolar.IntegrationTests` | Pruebas de integración (WebApplicationFactory + Testcontainers MySQL) | `WebApi` |

## Regla de dependencia vigente

`Domain` no depende de nada del proyecto. `Application` solo de `Domain`. Los adaptadores (`Persistence`, `Identity`, `WebApi`) dependen hacia adentro. Los controllers no usan `Persistence` ni `DbContext`: solo `IMediator`.

Nota: el documento `ODD_AGENTIC_ARCHITECTURE_MVP.md` asume que `Domain` depende de `Application`. **No es así**: `Domain.csproj` no tiene referencias de proyecto y sus `using` son solo `Domain.*`. La Misión Piloto #1 se redefinió por eso (ver `docs/odd/README.md`).

## Deuda arquitectónica conocida (no corregir sin tarea ODD)

1. **Reglas de negocio en handlers:** la validación de cupo (`Disponibles < 1`) vive en `ValidarReinscripcionCommandHandler` y `ValidarNuevaMateriaCommandHandler`, no en el agregado. Con `Disponibles` nulo la comparación da `false` y la inscripción pasa.
2. **Entidades construidas desde DTOs con AutoMapper:** los handlers de reinscripción crean `GrupoHorario` a partir de `HorariosValidacionDto`.
3. **Entidades anémicas:** la mayoría expone setters públicos; solo `Inscripcion`, `Alumno` e `HistorialAcademico` encapsulan colecciones.
4. **Excepciones de dominio → HTTP 500:** el dominio lanza `InvalidOperationException`/`KeyNotFoundException` y `ErrorHandlerMiddleware` solo traduce `ApiException`/`ValidationException` a 400.
5. **`Common` referencia `Application` sin usarlo.**
6. **Sin aislamiento multi-tenant** (ver `/.agents/knowledge/active-tenants.md`).
7. **23 warnings de compilación** (nulabilidad). Por eso `TreatWarningsAsErrors` no está activo.
