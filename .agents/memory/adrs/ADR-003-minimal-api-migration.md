# ADR-003: Migración de Controladores MVC a .NET 10 Minimal APIs

- **Status:** Implemented
- **Date:** 2026-08-23
- **Domain:** Backend WebApi (`WebApi` Module & Presentation Layer)

## Context

Anteriormente, el módulo `WebApi` administraba los puntos de entrada HTTP mediante controladores MVC tradicionales heredados de `BaseApiController` y registrados vía `services.AddControllers()` y `app.MapControllers()`.

Esta práctica introducía sobrecarga innecesaria en la capa de presentación:
1. Overhead de reflexión y pipelines de MVC Controllers no requeridos para una API Web sin vistas.
2. Acoplamiento a `Microsoft.AspNetCore.Mvc` y herencia de controladores base.
3. Complejidad en la resolución de binding y middleware de MVC.

## Technical Justification

Se aprobó e implementó la migración hacia **Minimal APIs en .NET 10** bajo el patrón de métodos de extensión estáticos agrupados por módulo (`Opción A`):

1. **Agrupamiento Modular por Archivo (`backend/WebApi/Endpoints/`):** Creación de archivos estáticos dedicados por dominio (e.g. `AuthEndpoints.cs`) exponiendo métodos de extensión `public static RouteGroupBuilder MapAuthEndpoints(this IEndpointRouteBuilder routes)`.
2. **Mapeador de Respuestas Estandarizado (`ResultExtensions.cs`):** Implementación de `ToHttpResult<T>(this Response<T> response)` para traducir el wrapper `Response<T>` de la capa de aplicación hacia `IResult` nativos (`TypedResults.Ok`, `TypedResults.Created`, `TypedResults.NoContent`, `TypedResults.NotFound`, `TypedResults.Unauthorized`, `TypedResults.BadRequest`).
3. **Eliminación Total de Controladores MVC:** Deprecación y remoción física de `AuthController.cs`, `BaseApiController.cs` y `services.AddControllers()`.
4. **Mantenibilidad y Rendimiento:** Mayor rendimiento de ruteo HTTP en .NET 10, cero dependencias externas y conservación limpia del contenedor DI con `services.AddAuthorization()`.

## Verification & Impact

- **Compilación**: 0 errores de compilación en `WebApi.csproj`.
- **Pruebas**: 330 pruebas unitarias y 39 pruebas de integración pasadas al 100%.
- **Cobertura**: Módulo `Core` con 81.33% y `Identity` con 89.65% de cobertura comprobada.
